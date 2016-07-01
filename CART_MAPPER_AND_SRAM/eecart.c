//
// Colecovision EEPROM Cartridge Support Code
//
// By Steven Tucker (classics@atarimax.com) and Fred Quimby
//
// Based on http://ww1.microchip.com/downloads/en/DeviceDoc/21178d.pdf

#include "eecart.h"

void _SCL( unsigned char state )
{
	switch ( state )
	{
		case 0x00: 
			*pSCL_HOTSPOT_LOW = 0xFF;
		break;

		default:		
			*pSCL_HOTSPOT_HIGH = 0xFF;
		break;
	}
}

void _SDA( unsigned char state )
{
	switch ( state )
	{
		case 0x00:
			*pSDA_HOTSPOT_LOW = 0xFF;
		break;
		
		default:
			*pSDA_HOTSPOT_HIGH = 0xFF;
		break;
	}
}

unsigned char SDA_READ( void )
{
	*pSDA_INPUT = 0xFF;
	return(*pSDA_INPUT & 0x01);
}

void SDA_STOP ( void )
{
	_SDA(0); 
	_SCL(1);
	_SDA(1);
}


void SDA_START ( void )
{
	SDA_STOP();
	// Minimum setup time is 600ns before bringing SDA low
	_SDA(0);
	// Minimum setup time is 600ns before bringing SCL low
	_SCL(0);
	// Minimum hold time is 300ns
}

void SDA_CLOCK_OUT_BIT ( unsigned char state )
{
	// SCL must be low before changing SDA, and should be if a previous DATA bit was sent or a START condition was issued.	
	_SDA( state );
	// Minimum 100ns hold time (TSU:DAT)
	_SCL(1);
	// Minimum 600ns hold time (tHIGH)
	_SCL(0);
}

unsigned char SDA_CLOCK_IN_BIT ( void )
{
	unsigned char input_data;

	// Float SDA before changing clock
	_SDA(1);
	
	// Clock SCL
	_SCL(1);
	
	// Data will be valid during high SCL period
	input_data = SDA_READ();

	// Return SCL low
	_SCL(0);

	// Done
	return( input_data );
}

unsigned char BYTE_READ ( void )
{
	unsigned char data;
	unsigned char loop;

	// Get bits, MSB first
	for (loop = 0; loop < 8; loop++)
	{
		data <<= 1;
		data |= SDA_CLOCK_IN_BIT();
	}
	
	// Done
	return( data );
}

unsigned char BYTE_WRITE ( unsigned char data )
{
	unsigned char loop;

	// Transmit 8 bits
	for (loop = 0; loop < 8; loop++)
	{
		SDA_CLOCK_OUT_BIT(data & 0x80);
		data <<= 1;
	}

	return(SDA_CLOCK_IN_BIT() == 0x00);
}

unsigned char eeprom_read ( unsigned char device_address, unsigned char address, unsigned char * data )
{
	unsigned char control_byte;
	
	// Issue START condition
	SDA_START();

	// Transmit AAAAxxx0
	control_byte = ((device_address << 4) & 0xF0);

	// Transmit device address and operation 
	if (!BYTE_WRITE( control_byte ))
	{
		SDA_STOP();
		return(EEPROM_ERROR_COMMAND);
	}
	
	// Transmit address
	if (!BYTE_WRITE( address ))
	{
		SDA_STOP();
		return(EEPROM_ERROR_ADDRESS);
	}
	
	// Issue START condition
	SDA_START();
	
	// Send control byte with read set AAAAxxx1
	control_byte = (((device_address << 4) & 0xF0) | 0x01);

	// Transmit device address and operation 
	if (!BYTE_WRITE( control_byte ))
	{
		SDA_STOP();
		return(EEPROM_ERROR_COMMAND);
	}

	// Clock in 8 data bits
	*data = BYTE_READ();
	
	// Set STOP condition
	SDA_STOP();
	
	// Done
	return(EEPROM_OK);
}

unsigned char eeprom_write( unsigned char device_address, unsigned char address, unsigned char data, unsigned char timeout_cycles )
{
	unsigned char control_byte;
	
	// Issue START condition
	SDA_START();

	// Transmit AAAAxxx0
	control_byte = ((device_address << 4) & 0xF0);

	// Transmit device address and operation 
	if (!BYTE_WRITE( control_byte ))
	{
		SDA_STOP();
		return(EEPROM_ERROR_COMMAND);
	}
	
	// Transmit address
	if (!BYTE_WRITE( address ))
	{
		SDA_STOP();
		return(EEPROM_ERROR_ADDRESS);
	}
	
	// Transmit data
	if (!BYTE_WRITE( data ))
	{
		SDA_STOP();
		return(EEPROM_ERROR_DATA);
	}
	
	// Issue STOP to initiate write cycle
	SDA_STOP(); 

	// The microchip datasheet lists the write cycle time for the 24C00 as 4ms
	do
	{
		// Poll for ACK on beginning of write command
		SDA_START();

		// Issue command
		if (BYTE_WRITE( control_byte ))
		{
			SDA_STOP();
			return(EEPROM_OK);
		}
	} 
	while (timeout_cycles-- > 0);
	
	// Operation timed out waiting for write cycle to finish
	SDA_STOP();
	return(EEPROM_ERROR_TIMEOUT);
}	


unsigned char eeprom_read_16 ( unsigned char device_address, unsigned short address, unsigned char * data )
{
    unsigned char control_byte;
    
    // Issue START condition
    SDA_START();

    // Transmit AAAAxxx0
    control_byte = ((device_address << 4) & 0xF0);

    // Transmit device address and operation
    if (!BYTE_WRITE( control_byte ))
    {
        SDA_STOP();
        return(EEPROM_ERROR_COMMAND);
    }
    
    // Transmit address high bits
    if (!BYTE_WRITE((address >> 8) & 0x1F))
    {
        SDA_STOP();
        return(EEPROM_ERROR_ADDRESS);
    }

    // Transmit address low bits
    if (!BYTE_WRITE(address & 0xFF)
    {
        SDA_STOP();
        return(EEPROM_ERROR_ADDRESS);
    }
    
    // Issue START condition
    SDA_START();
    
    // Send control byte with read set AAAAxxx1
    control_byte = (((device_address << 4) & 0xF0) | 0x01);

    // Transmit device address and operation
    if (!BYTE_WRITE( control_byte ))
    {
        SDA_STOP();
        return(EEPROM_ERROR_COMMAND);
    }

    // Clock in 8 data bits
    *data = BYTE_READ();
    
    // Set STOP condition
    SDA_STOP();
    
    // Done
    return(EEPROM_OK);
}

unsigned char eeprom_write_16( unsigned char device_address, unsigned short address, unsigned char data, unsigned char timeout_cycles )
{
    unsigned char control_byte;
    
    // Issue START condition
    SDA_START();

    // Transmit AAAAxxx0
    control_byte = ((device_address << 4) & 0xF0);

    // Transmit device address and operation
    if (!BYTE_WRITE( control_byte ))
    {
        SDA_STOP();
        return(EEPROM_ERROR_COMMAND);
    }
    
    // Transmit address high bits
    if (!BYTE_WRITE((address >> 8) & 0x1F))
    {
        SDA_STOP();
        return(EEPROM_ERROR_ADDRESS);
    }

    // Transmit address low bits
    if (!BYTE_WRITE(address & 0xFF)
    {
        SDA_STOP();
        return(EEPROM_ERROR_ADDRESS);
    }
    
    // Transmit data
    if (!BYTE_WRITE( data ))
    {
        SDA_STOP();
        return(EEPROM_ERROR_DATA);
    }
    
    // Issue STOP to initiate write cycle
    SDA_STOP();

    // The microchip datasheet lists the write cycle time for the 24C00 as 4ms
    do
    {
        // Poll for ACK on beginning of write command
        SDA_START();

        // Issue command
        if (BYTE_WRITE( control_byte ))
        {
            SDA_STOP();
            return(EEPROM_OK);
        }
    }
    while (timeout_cycles-- > 0);
    
    // Operation timed out waiting for write cycle to finish
    SDA_STOP();
    return(EEPROM_ERROR_TIMEOUT);
}        

		