namespace com.training.courses;

using { managed } from '@sap/cds/common';

entity Categories {
    key ID          : UUID;
        NAME        : String(100);
        DESCRIPTION : String(255);
        courses     : Association to many Courses on courses.CATAGORY = $self;
}

entity Courses : managed {
    key COURSE_ID     : UUID;
        COURSE_NAME   : String(150);
        PRICE         : Decimal(10, 2);
        LANGUAGE_CODE : String(20);
        CATAGORY      : Association to Categories;
}