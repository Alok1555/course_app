sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/training/courses/coursesui/test/integration/pages/CoursesList.gen",
	"com/training/courses/coursesui/test/integration/pages/CoursesObjectPage.gen"
], function (JourneyRunner, CoursesListGenerated, CoursesObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/training/courses/coursesui') + '/test/flp.html#app-preview',
        pages: {
			onTheCoursesListGenerated: CoursesListGenerated,
			onTheCoursesObjectPageGenerated: CoursesObjectPageGenerated
        },
        async: true
    });

    return runner;
});

