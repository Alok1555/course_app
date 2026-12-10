using { com.training.courses as db } from '../db/schema';

service CourseService @(path: '/course-srv') {

    @odata.draft.enabled
    entity Courses as projection on db.Courses;

    @readonly
    entity Categories as projection on db.Categories;
}