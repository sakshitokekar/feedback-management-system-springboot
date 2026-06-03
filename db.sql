-- Feedback App Database
-- Author: Sakshi Tokekar

drop database if exists feedback_db;
create database if not exists feedback_db;
use feedback_db;

create table if not exists feedback
(
        id integer auto_increment primary key,
        name varchar(30),
        feedback varchar(1000)
);

desc feedback;
