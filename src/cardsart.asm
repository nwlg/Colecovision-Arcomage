;cards graphics & color



/*
	COLECO
	45,46 	pag 3
	93,102	pag 2
	1-68	pag 2
	69-101	pag	3


*/


card_graph1:
	dw	card_tiles1
card_color1:
	incbin "binary_data/brickshortage.bin.pletter.col"
card_tiles1:
	incbin "binary_data/brickshortage.bin.pletter.til"
	
	
card_graph2:
	dw	card_tiles35
card_color2:
	incbin "binary_data/luckycache.bin.pletter.col"	



card_graph3:
	dw	card_tiles3
card_color3:
	incbin "binary_data/friendlyterrain.bin.pletter.col"
card_tiles3:
	incbin "binary_data/friendlyterrain.bin.pletter.til"



card_graph4:
	dw	card_tiles4
card_color4:
	incbin "binary_data/miners.bin.pletter.col"
card_tiles4:
	incbin "binary_data/miners.bin.pletter.til"


card_graph5:
	dw	card_tiles5
card_color5:
	incbin "binary_data/motherlode.bin.pletter.col"
card_tiles5:
	incbin "binary_data/motherlode.bin.pletter.til"


card_graph6:
	dw	card_tiles6
card_color6:
	incbin "binary_data/dwarvenminer.bin.pletter.col"
card_tiles6:
	incbin "binary_data/dwarvenminer.bin.pletter.til"




card_graph7:
	dw	card_tiles7
card_color7:
	incbin "binary_data/workovertime.bin.pletter.col"
card_tiles7:
	incbin "binary_data/workovertime.bin.pletter.til"


card_graph8:
	dw	card_tiles8
card_color8:
	incbin "binary_data/coppingthetech.bin.pletter.col"
card_tiles8:
	incbin "binary_data/coppingthetech.bin.pletter.til"


card_graph9:
	dw	card_tiles9
card_color9:
	incbin "binary_data/basicwall.bin.pletter.col"
card_tiles9:
	incbin "binary_data/basicwall.bin.pletter.til"
	

card_graph10:
	dw	card_tiles10
card_color10:
	incbin "binary_data/sturdywall.bin.pletter.col"
card_tiles10:
	incbin "binary_data/sturdywall.bin.pletter.til"


card_graph11:
	dw	card_tiles11
card_color11:
	incbin "binary_data/innovations.bin.pletter.col"
card_tiles11:
	incbin "binary_data/innovations.bin.pletter.til"


card_graph12:
	dw	card_tiles12
card_color12:
	incbin "binary_data/foundations.bin.pletter.col"
card_tiles12:
	incbin "binary_data/foundations.bin.pletter.til"


card_graph13:
	dw	card_tiles13
card_color13:
	incbin "binary_data/tremors.bin.pletter.col"
card_tiles13:
	incbin "binary_data/tremors.bin.pletter.til"


card_graph14:
	dw	card_tiles14
card_color14:
	incbin "binary_data/secretroom.bin.pletter.col"
card_tiles14:
	incbin "binary_data/secretroom.bin.pletter.til"



card_graph15:
	dw	card_tiles15
card_color15:
	incbin "binary_data/earthquake.bin.pletter.col"
card_tiles15:
	incbin "binary_data/earthquake.bin.pletter.til"



card_graph16:
	dw	card_tiles9			;set basic wall pic
card_color16:
	incbin "binary_data/basicwall_color2.bin.pletter.col"
card_tiles16:
	;incbin "binary_data/bigwall.bin.pletter.til"



card_graph17:
	dw	card_tiles17
card_color17:
	incbin "binary_data/collapse.bin.pletter.col"
card_tiles17:
	incbin "binary_data/collapse.bin.pletter.til"


card_graph18:
	dw	card_tiles18
card_color18:
	incbin "binary_data/newequipment.bin.pletter.col"
card_tiles18:
	incbin "binary_data/newequipment.bin.pletter.til"


card_graph19:
	dw	card_tiles19
card_color19:
	incbin "binary_data/stripmine.bin.pletter.col"
card_tiles19:
	incbin "binary_data/stripmine.bin.pletter.til"



card_graph20:
	dw	card_tiles10		;sturdy wall pic
card_color20:
	incbin "binary_data/sturdywall_color2.bin.pletter.col"
card_tiles20:
	;incbin "binary_data/reinforcedwall.bin.pletter.til"



card_graph21:
	dw	card_tiles21
card_color21:
	incbin "binary_data/porticulus.bin.pletter.col"
card_tiles21:
	incbin "binary_data/porticulus.bin.pletter.til"


card_graph22:
	dw	card_tiles22
card_color22:
	incbin "binary_data/crystalrocks.bin.pletter.col"
card_tiles22:
	incbin "binary_data/crystalrocks.bin.pletter.til"


card_graph23:
	dw	card_tiles23
card_color23:
	incbin "binary_data/harmonicore.bin.pletter.col"
card_tiles23:
	incbin "binary_data/harmonicore.bin.pletter.til"


card_graph24:
	dw	card_tiles9			;set basic wall pic
card_color24:
	incbin "binary_data/basicwall_color3.bin.pletter.col"
card_tiles24:
	;incbin "binary_data/mongowall.bin.pletter.til"



card_graph25:
	dw	card_tiles25
card_color25:
	incbin "binary_data/focusseddesigns.bin.pletter.col"
card_tiles25:
	incbin "binary_data/focusseddesigns.bin.pletter.til"



card_graph26:
	dw	card_tiles26
card_color26:
	incbin "binary_data/greatwall.bin.pletter.col"
card_tiles26:
	incbin "binary_data/greatwall.bin.pletter.til"



card_graph27:
	dw	card_tiles27
card_color27:
	incbin "binary_data/rocklauncher.bin.pletter.col"
card_tiles27:
	incbin "binary_data/rocklauncher.bin.pletter.til"


card_graph28:
	dw	card_tiles28
card_color28:
	incbin "binary_data/dragonsheart.bin.pletter.col"
card_tiles28:
	incbin "binary_data/dragonsheart.bin.pletter.til"


card_graph29:
	dw	card_tiles29
card_color29:
	incbin "binary_data/forcedlabor.bin.pletter.col"
card_tiles29:
	incbin "binary_data/forcedlabor.bin.pletter.til"


card_graph30:
	dw	card_tiles30
card_color30:
	incbin "binary_data/rockgarden.bin.pletter.col"
card_tiles30:
	incbin "binary_data/rockgarden.bin.pletter.til"


card_graph31:
	dw	card_tiles31
card_color31:
	incbin "binary_data/floodwater.bin.pletter.col"
card_tiles31:
	incbin "binary_data/floodwater.bin.pletter.til"



card_graph32:
	dw	card_tiles1
card_color32:
	incbin "binary_data/barracks.bin.pletter.col"







card_graph34:
	dw	card_tiles34
card_color34:
	incbin "binary_data/shift.bin.pletter.col"
card_tiles34:
	incbin "binary_data/shift.bin.pletter.til"


card_graph35:
	dw	card_tiles35
card_color35:
	incbin "binary_data/quartz.bin.pletter.col"
card_tiles35:
	incbin "binary_data/quartz.bin.pletter.til"




card_graph36:
	dw	card_tiles36
card_color36:
	incbin "binary_data/smokyquartz.bin.pletter.col"
card_tiles36:
	incbin "binary_data/smokyquartz.bin.pletter.til"
	
	

card_graph37:
	dw	card_tiles44
card_color37:
	incbin "binary_data/amethyst.bin.pletter.col"
card_tiles37:
	;incbin "binary_data/diamond.bin.pletter.til"
	
	
	

card_graph38:
	dw	card_tiles38
card_color38:
	incbin "binary_data/spellweavers.bin.pletter.col"
card_tiles38:
	incbin "binary_data/spellweavers.bin.pletter.til"
		



card_graph39:
	dw	card_tiles39
card_color39:
	incbin "binary_data/prism.bin.pletter.col"
card_tiles39:
	incbin "binary_data/prism.bin.pletter.til"



card_graph40:
	dw	card_tiles40
card_color40:
	incbin "binary_data/lodestone.bin.pletter.col"
card_tiles40:
	incbin "binary_data/lodestone.bin.pletter.til"


card_graph41:
	dw	card_tiles41
card_color41:
	incbin "binary_data/solarflare.bin.pletter.col"
card_tiles41:
	incbin "binary_data/solarflare.bin.pletter.til"



card_graph42:
	dw	card_tiles42
card_color42:
	incbin "binary_data/crystalmatrix.bin.pletter.col"
card_tiles42:
	incbin "binary_data/crystalmatrix.bin.pletter.til"



card_graph43:
	dw	card_tiles43
card_color43:
	incbin "binary_data/gemstoneflaw.bin.pletter.col"
card_tiles43:
	incbin "binary_data/gemstoneflaw.bin.pletter.til"




card_graph44:
	dw	card_tiles44
card_color44:
	incbin "binary_data/ruby.bin.pletter.col"
card_tiles44:
	incbin "binary_data/ruby.bin.pletter.til"




card_graph47:
	dw	card_tiles23
card_color47:
	incbin "binary_data/harmonicvibe.bin.pletter.col"



card_graph48:
	dw	card_tiles38
card_color48:
	incbin "binary_data/parity.bin.pletter.col"




card_graph49:
	dw	card_tiles49
card_color49:
	incbin "binary_data/emerald.bin.pletter.col"
card_tiles49:
	incbin "binary_data/emerald.bin.pletter.til"





card_graph50:
	dw	card_tiles50
card_color50:
	incbin "binary_data/pearlofwisdom.bin.pletter.col"
card_tiles50:
	incbin "binary_data/pearlofwisdom.bin.pletter.til"





card_graph51:
	dw	card_tiles28
card_color51:
	incbin "binary_data/shatterer.bin.pletter.col"



card_graph52:
	dw	card_tiles61
card_color52:
	incbin "binary_data/crumblestone.bin.pletter.col"



card_graph53:
	dw	card_tiles44
card_color53:
	incbin "binary_data/sapphire.bin.pletter.col"




card_graph54:
	dw	card_tiles54
card_color54:
	incbin "binary_data/discord.bin.pletter.col"
card_tiles54:
	incbin "binary_data/discord.bin.pletter.til"







card_graph55:
	dw	card_tiles55
card_color55:
	incbin "binary_data/fireruby.bin.pletter.col"
card_tiles55:
	incbin "binary_data/fireruby.bin.pletter.til"








card_graph57:
	dw	card_tiles57
card_color57:
	incbin "binary_data/crystalshield.bin.pletter.col"
card_tiles57:
	incbin "binary_data/crystalshield.bin.pletter.til"





card_graph58:
	dw	card_tiles49
card_color58:
	incbin "binary_data/empathygem.bin.pletter.col"





card_graph59:
	dw	card_tiles44
card_color59:
	incbin "binary_data/diamond.bin.pletter.col"
card_tiles59:
	;incbin "binary_data/diamond.bin.pletter.til"




card_graph60:
	dw	card_tiles49
card_color60:
	incbin "binary_data/apprentice.bin.pletter.col"





card_graph61:
	dw	card_tiles61
card_color61:
	incbin "binary_data/lavajewel.bin.pletter.col"
card_tiles61:
	incbin "binary_data/lavajewel.bin.pletter.til"



card_graph62:
	dw	card_tiles62
card_color62:
	incbin "binary_data/dragonseye.bin.pletter.col"
card_tiles62:
	incbin "binary_data/dragonseye.bin.pletter.til"





card_graph63:
	dw	card_tiles43
card_color63:
	incbin "binary_data/crystalize.bin.pletter.col"




card_graph64:
	dw	card_tiles64
card_color64:
	incbin "binary_data/bagofbubbles.bin.pletter.col"
card_tiles64:
	incbin "binary_data/bagofbubbles.bin.pletter.til"





card_graph65:
	dw	card_tiles65
card_color65:
	incbin "binary_data/rainbow.bin.pletter.col"
card_tiles65:
	incbin "binary_data/rainbow.bin.pletter.til"





card_graph66:
	dw	card_tiles49
card_color66:
	incbin "binary_data/sanctuary.bin.pletter.col"





card_graph67:
	dw	card_tiles67
card_color67:
	incbin "binary_data/lightningshard.bin.pletter.col"
card_tiles67:
	incbin "binary_data/lightningshard.bin.pletter.til"






card_graph68:
	dw	card_tiles43
card_color68:
	incbin "binary_data/phasejewel.bin.pletter.col"




	
card_graph93:
	dw	card_tiles4
card_color93:
	incbin "binary_data/thiefs.bin.pletter.col"
	
	
card_graph102:
	dw	card_tiles40
card_color102:
	incbin "binary_data/rockstompers.bin.pletter.col"	



;COLECO
;sobran unos 487bytes en este bloque ... rutinas parcheo bios? ^_^
