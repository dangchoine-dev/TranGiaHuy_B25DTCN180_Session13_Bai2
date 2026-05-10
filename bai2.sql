create database bai2s13;
use bai2s13;
create table appointments (
    appointment_id int,
    patient_name varchar(50),
    doctor_name varchar(50),
    appointment_date date,
    status varchar(20)
);
insert into appointments values
(101, 'loc shadow', 'dr. minh', '2024-06-01', 'pending'),
(102, 'tran ha linh', 'dr. minh', '2024-06-02', 'completed'),
(103, 'I Hades', 'dr. huy',  '2024-06-03', 'pending'),
(104, 'gohan', 'dr. huy', '2024-06-04', 'pending');
delimiter //
create trigger preventstatusrevert
before update on appointments
for each row
begin
    if old.status = 'completed' then
        signal sqlstate '45000'
        set message_text = 'loi: lich kham da hoan thanh, khong duoc phep cap nhat!';
    end if;
end //
delimiter ;
alter table appointments
add primary key (appointment_id);
-- theo e minh se dung OLD vi no se chua trang thai trc khi update nen minh se can bt lich kham da tung completed hay chx de chan viec sua nguoc lai 
update appointments
set status = 'completed'
where appointment_id = 104;
update appointments
set status = 'pending'
where appointment_id = 102;
select * from appointments;