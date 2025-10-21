all: libhello.a

libhello.a: hello.o b~hello.o
	ar rcs $@ $^

hello.o: hello.adb hello.ads
	gnatmake -fPIC -c -o $@ $<

b~hello.o: b~hello.adb b~hello.ads
	gnatmake -fPIC -c -o $@ $<

b~hello.adb: hello.ali
	gnatbind -n $<

hello.ali: hello.o

clean:
	rm -rf *.o *.ali *.a b~*
