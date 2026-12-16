PRAGMA foreign_keys=ON;

-- Таблица специальностей
CREATE TABLE Specialties (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

-- Таблица врачей
CREATE TABLE Doctors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    specialty_id INTEGER NOT NULL,
    phone TEXT,
    FOREIGN KEY (specialty_id) REFERENCES Specialties(id)
);

-- Таблица пациентов
CREATE TABLE Patients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL
);

-- Таблица расписания
CREATE TABLE Schedules (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    doctor_id INTEGER NOT NULL,
    weekday INTEGER NOT NULL CHECK(weekday BETWEEN 1 AND 7),
    start_time TEXT NOT NULL,
    end_time TEXT NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(id)
);

-- Таблица записей на приём
CREATE TABLE Appointments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    doctor_id INTEGER NOT NULL,
    patient_id INTEGER NOT NULL,
    appointment_datetime TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'Запланирован',
    FOREIGN KEY (doctor_id) REFERENCES Doctors(id),
    FOREIGN KEY (patient_id) REFERENCES Patients(id)
);

-- Добавляем специальности
INSERT INTO Specialties (name) VALUES
('Терапевт'),
('Хирург'),
('Кардиолог');

-- Добавляем врачей
INSERT INTO Doctors (full_name, specialty_id, phone) VALUES
('Иванов Иван Иванович', 1, '89001112233'),
('Петров Петр Петрович', 2, '89002223344'),
('Сидорова Анна Сергеевна', 3, '89003334455');

-- Добавляем пациентов
INSERT INTO Patients (full_name, phone) VALUES
('Алексей Смирнов', '89101112233'),
('Мария Кузнецова', '89202223344'),
('Дмитрий Волков', '89303334455');

-- Добавляем расписание
INSERT INTO Schedules (doctor_id, weekday, start_time, end_time) VALUES
(1, 1, '09:00', '15:00'),
(1, 3, '09:00', '15:00'),
(2, 2, '10:00', '16:00'),
(3, 5, '08:00', '14:00');

-- Добавляем записи на приём
INSERT INTO Appointments
(doctor_id, patient_id, appointment_datetime, status) VALUES
(1, 1, '2026-12-04 10:00', 'Запланирован'),
(2, 2, '2026-12-04 11:00', 'Запланирован'),
(3, 3, '2026-12-05 09:00', 'Запланирован');
