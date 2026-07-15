# NetDoctor full scan alias for Sprint 1

/system script remove [find name="netdoctor-full-scan"];
/system script add name="netdoctor-full-scan" policy=read,write,test source={
    /system script run netdoctor-create-baseline;
};
