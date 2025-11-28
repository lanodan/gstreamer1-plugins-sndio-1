BSD_INSTALL_LIB?=	install -s -m 444
MKDIR?=	mkdir -p
PKG_CONFIG?=pkg-config

GST_CFLAGS!=	${PKG_CONFIG} --cflags gstreamer-plugins-base-1.0 gstreamer-audio-1.0
GST_LIBS!=	${PKG_CONFIG} --libs gstreamer-plugins-base-1.0 gstreamer-audio-1.0
GST_PLUGINDIR!=	${PKG_CONFIG} --variable=pluginsdir gstreamer-plugins-base-1.0

SNDIO_CFLAGS!=	${PKG_CONFIG} --cflags sndio
SNDIO_LIBS!=	${PKG_CONFIG} --libs sndio

CFLAGS+=	-DHAVE_CONFIG_H -fPIC ${GST_CFLAGS} ${SNDIO_CFLAGS}

LDFLAGS+=	-Wl,--as-needed

OBJS=	gstsndio.o \
	sndiosink.o \
	sndiosrc.o

all: libgstsndio.so

libgstsndio.so: ${OBJS}
	${CC} ${LDFLAGS} -shared -o libgstsndio.so ${OBJS} ${GST_LIBS} ${SNDIO_LIBS}

clean:
	rm -f libgstsndio.so ${OBJS}

install:
	${MKDIR} ${DESTDIR}${GST_PLUGINDIR}
	${BSD_INSTALL_LIB} libgstsndio.so ${DESTDIR}${GST_PLUGINDIR}
