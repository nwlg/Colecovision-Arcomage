#define DEVICE_ADDRESS_24C00	0x0000000A

#define EEPROM_OK		0x00
#define EEPROM_ERROR_COMMAND	0x01
#define EEPROM_ERROR_ADDRESS	0x02
#define EEPROM_ERROR_DATA	0x03
#define EEPROM_ERROR_TIMEOUT	0x04

#define SDA_INPUT		0xFF80
#define pSDA_INPUT		((volatile unsigned char *)SDA_INPUT)
#define BANK1_HOTSPOT		0xFF90
#define pBANK1_HOTSPOT		((volatile unsigned char *)BANK1_HOTSPOT)
#define BANK2_HOTSPOT		0xFFA0
#define pBANK2_HOTSPOT		((volatile unsigned char *)BANK2_HOTSPOT)
#define BANK3_HOTSPOT		0xFFB0
#define pBANK3_HOTSPOT		((volatile unsigned char *)BANK3_HOTSPOT)
#define SCL_HOTSPOT_LOW		0xFFC0
#define pSCL_HOTSPOT_LOW	((volatile unsigned char *)SCL_HOTSPOT_LOW)
#define SCL_HOTSPOT_HIGH	0xFFD0
#define pSCL_HOTSPOT_HIGH	((volatile unsigned char *)SCL_HOTSPOT_HIGH)
#define SDA_HOTSPOT_LOW		0xFFE0
#define pSDA_HOTSPOT_LOW	((volatile unsigned char *)SDA_HOTSPOT_LOW)
#define SDA_HOTSPOT_HIGH	0xFFF0
#define pSDA_HOTSPOT_HIGH	((volatile unsigned char *)SDA_HOTSPOT_HIGH)

void _SCL( unsigned char state );
void _SDA( unsigned char state );
unsigned char SDA_READ( void );
void SDA_STOP ( void );
void SDA_START ( void );
void SDA_CLOCK_OUT_BIT ( unsigned char state );
unsigned char SDA_CLOCK_IN_BIT ( void );
unsigned char BYTE_READ ( void );
unsigned char BYTE_WRITE ( unsigned char data );
unsigned char eeprom_read ( unsigned char device_address, unsigned char address, unsigned char * data );
unsigned char eeprom_write( unsigned char device_address, unsigned char address, unsigned char data, unsigned char timeout_cycles );
unsigned char eeprom_read_16 ( unsigned char device_address, unsigned short address, unsigned char * data );
unsigned char eeprom_write_16( unsigned char device_address, unsigned short address, unsigned char data, unsigned char timeout_cycles );
