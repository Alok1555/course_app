using CourseService as service from './cat-service';

annotate service.Courses with @(
    UI.HeaderInfo: {
        TypeName      : 'Course',
        TypeNamePlural: 'Courses',
        Title         : { Value: COURSE_NAME },
        Description   : { Value: LANGUAGE_CODE }
    },
    UI.SelectionFields: [ CATAGORY_ID, LANGUAGE_CODE ],
    UI.LineItem: [
        { Value: COURSE_NAME,   Label: 'Course Name' },
        { Value: CATAGORY_ID,   Label: 'Category' },
        { Value: PRICE,         Label: 'Price' },
        { Value: LANGUAGE_CODE, Label: 'Language' }
    ],
    UI.Facets: [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'CourseDetailsFacet',
            Label : 'Course Details',
            Target: '@UI.FieldGroup#GeneralInfo'
        }
    ],
    UI.FieldGroup #GeneralInfo: {
        Data: [
            { Value: COURSE_NAME,   Label: 'Course Name' },
            { Value: CATAGORY_ID,   Label: 'Category' },
            { Value: PRICE,         Label: 'Price' },
            { Value: LANGUAGE_CODE, Label: 'Language' }
        ]
    }
);

annotate service.Courses with {
    CATAGORY @(
        Common.Text: CATAGORY.NAME,
        Common.TextArrangement: #TextOnly,
        Common.ValueList: {
            Label         : 'Categories',
            CollectionPath: 'Categories',
            Parameters    : [
                { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: CATAGORY_ID, ValueListProperty: 'ID' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'NAME' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'DESCRIPTION' }
            ]
        }
    );
};