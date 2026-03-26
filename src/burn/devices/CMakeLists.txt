# alpha8201.cpp uses hmcs40 directly - declare before the CPU collector runs
fbneo_require_cpus(hmcs40)

add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/cpu" "${CMAKE_CURRENT_BINARY_DIR}/cpu")

fbneo_declare_subsystem(fbneo_devices)

# vdc.cpp needs pce.h, which moved to the nec vendor dir after migration.
target_include_directories(fbneo_devices PRIVATE "${FBNEO_SOURCE_ROOT}/burn/drv/nec")

fbneo_add_sources(
	TARGET fbneo_devices
	CORE devices
	PRIMARY
		6821pia.cpp
		6840ptm.cpp
		74259.cpp
		8255ppi.cpp
		8257dma.cpp
		ad59mc07.cpp
		alpha8201.cpp
		atariic.cpp
		atarijsa.cpp
		atarimo.cpp
		atarirle.cpp
		atarivad.cpp
		avgdvg.cpp
		bsmt2000.cpp
		c169.cpp
		decobsmt.cpp
		ds2404.cpp
		dtimer.cpp
		earom.cpp
		eeprom.cpp
		epic12.cpp
		gaelco_crypt.cpp
		i2ceeprom.cpp
		i4x00.cpp
		i8155.cpp
		intelfsh.cpp
		joyprocess.cpp
		k1ge.cpp
		kaneko_hit.cpp
		kaneko_tmap.cpp
		mathbox.cpp
		mb87078.cpp
		mermaid.cpp
		midcsd.cpp
		midcvsd.cpp
		midsat.cpp
		midsg.cpp
		midssio.cpp
		midtcs.cpp
		namco_c45.cpp
		namcoio.cpp
		nb1414m4_8bit.cpp
		nb1414m4.cpp
		nmk004.cpp
		nmk112.cpp
		pandora.cpp
		pic8259.cpp
		pit8253.cpp
		poly.cpp
		qs1000.cpp
		resnet.cpp
		rtc9701.cpp
		seibucop.cpp
		seibusnd.cpp
		serflash.cpp
		sknsspr.cpp
		slapstic.cpp
		st0020.cpp
		t5182.cpp
		timekpr.cpp
		tlc34076.cpp
		tms34061.cpp
		tms9928a.cpp
		v3021.cpp
		vdc.cpp
		watchdog.cpp
		x2212.cpp
)
