# Mapping Status: Clean Architecture Migration

## Overview
This document outlines the theoretical mapping of the "Student Results" and "Face Recognition" modules into the new Church Service Management System (CSMS) Clean Architecture structure.

**Note:** The original source repositories were not available for direct analysis. This mapping is based on standard conventions and the Unified Technical Plan requirements.

## 1. Authentication & Security (Phase 1)
- **Old Logic:** Likely handled ad-hoc or via basic Firebase/local auth in original repos.
- **New Location:** `lib/features/auth`
    - **Domain:** `lib/features/auth/domain` (UserEntity, AuthRepository Interface, LoginUseCase)
    - **Data:** `lib/features/auth/data` (AuthRemoteDataSource, AuthRepositoryImpl, UserModel)
    - **Presentation:** `lib/features/auth/presentation` (AuthBloc, LoginPage)
    - **Security:** RBAC (Admin, Servant, Student) enforced in `AuthRemoteDataSourceImpl` via Firestore `users` collection.

## 2. Students Results Module
- **Old Logic:** "Students_results" repository. Likely contained UI for viewing marks, admin UI for entering marks, and logic for calculating totals.
- **New Location:** `lib/features/results`
    - **Entities:** `lib/features/results/domain/entities` (Result, Subject, Term)
    - **Repositories:** `lib/features/results/domain/repositories/results_repository.dart` (Interface), `lib/features/results/data/repositories/results_repository_impl.dart` (Impl)
    - **Data Sources:** `lib/features/results/data/datasources` (Firestore for cloud, Hive for offline cache).
    - **Presentation:** `lib/features/results/presentation` (ResultsBloc, TimelineViewPage, ResultsEntryPage).

## 3. Attendance & Face Recognition Module
- **Old Logic:** "face_recognition" repository. Likely contained camera logic, ML kit integration, and attendance lists.
- **New Location:** `lib/features/attendance`
    - **Entities:** `lib/features/attendance/domain/entities` (AttendanceRecord, Event).
    - **Face Recognition:** *Reserved for Phase 2*. Will implement `FaceRecognitionService` in `lib/core/services` or `lib/features/attendance/data/datasources`.
    - **Manual/Barcode:** `lib/features/attendance/presentation` (AttendancePage, ScannerWidget).

## 4. Core Infrastructure
- **Sync Engine:** `lib/core/sync/sync_engine.dart` (New centralized logic for Offline-First).
- **Local Storage:** `lib/core/local/local_storage_service.dart` (Hive Wrapper).
