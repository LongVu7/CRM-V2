-- Backup of original taxonomy labels (major_data, status_data, source_data)
BEGIN;

-- 1. major_data
UPDATE major_data SET label = 'Quan tâm đúng ngành' WHERE id = 1; -- right_major_interest
UPDATE major_data SET label = 'Quan tâm gần ngành' WHERE id = 2; -- related_major_interest
UPDATE major_data SET label = 'Quan tâm khác ngành' WHERE id = 3; -- different_major_interest
UPDATE major_data SET label = 'Công nghệ thông tin' WHERE id = 4; -- information_technology
UPDATE major_data SET label = 'Kỹ thuật phần mềm' WHERE id = 5; -- software_engineering
UPDATE major_data SET label = 'Khoa học sức khỏe' WHERE id = 6; -- health_sciences
UPDATE major_data SET label = 'Trí tuệ nhân tạo - Khoa học dữ liệu' WHERE id = 7; -- ai_data_science
UPDATE major_data SET label = 'Khoa học máy tính' WHERE id = 8; -- computer_science
UPDATE major_data SET label = 'Nghệ thuật biểu diễn' WHERE id = 9; -- performing_arts
UPDATE major_data SET label = 'Trí tuệ nhân tạo - An ninh mạng' WHERE id = 10; -- ai_cyber_security
UPDATE major_data SET label = 'Hệ thống thông tin quản lý' WHERE id = 11; -- management_information_systems
UPDATE major_data SET label = 'Âm nhạc' WHERE id = 12; -- music
UPDATE major_data SET label = 'Thiết kế đồ họa' WHERE id = 13; -- graphic_design
UPDATE major_data SET label = 'Mạng máy tính và truyền thông dữ liệu' WHERE id = 14; -- computer_networks_data_communication
UPDATE major_data SET label = 'Mỹ thuật' WHERE id = 15; -- fine_arts
UPDATE major_data SET label = 'Truyền thông đa phương tiện' WHERE id = 16; -- multimedia_communications
UPDATE major_data SET label = 'Thiết kế mỹ thuật số' WHERE id = 17; -- digital_art_design
UPDATE major_data SET label = 'Sư phạm' WHERE id = 18; -- pedagogy
UPDATE major_data SET label = 'Quản trị kinh doanh' WHERE id = 19; -- business_administration
UPDATE major_data SET label = 'Marketing kỹ thuật số' WHERE id = 20; -- digital_marketing
UPDATE major_data SET label = 'Luật' WHERE id = 21; -- law
UPDATE major_data SET label = 'Quản trị marketing' WHERE id = 22; -- marketing_management
UPDATE major_data SET label = 'Quan hệ công chúng' WHERE id = 23; -- public_relations
UPDATE major_data SET label = 'Nông - Lâm - Ngư nghiệp' WHERE id = 24; -- agriculture_forestry_fishery
UPDATE major_data SET label = 'Quản trị sự kiện' WHERE id = 25; -- event_management
UPDATE major_data SET label = 'Thương mại điện tử' WHERE id = 26; -- e_commerce
UPDATE major_data SET label = 'Kiến trúc - Xây dựng' WHERE id = 27; -- architecture_construction
UPDATE major_data SET label = 'Quản trị truyền thông' WHERE id = 28; -- communication_management
UPDATE major_data SET label = 'Quản trị nguồn nhân lực' WHERE id = 29; -- human_resource_management
UPDATE major_data SET label = 'Hàng hải - Hàng không' WHERE id = 30; -- maritime_aviation
UPDATE major_data SET label = 'Kinh doanh quốc tế' WHERE id = 31; -- international_business
UPDATE major_data SET label = 'Quản trị nhà hàng khách sạn' WHERE id = 32; -- hospital_management
UPDATE major_data SET label = 'Thể dục thể thao' WHERE id = 33; -- physical_education_sports
UPDATE major_data SET label = 'Logistic' WHERE id = 34; -- logistics
UPDATE major_data SET label = 'Thương mại' WHERE id = 35; -- commerce
UPDATE major_data SET label = 'Tài chính - Ngân hàng' WHERE id = 36; -- finance_banking
UPDATE major_data SET label = 'Ngôn ngữ Anh' WHERE id = 37; -- english_language
UPDATE major_data SET label = 'Kế toán - Kiểm toán' WHERE id = 38; -- accounting_auditing
UPDATE major_data SET label = 'Du lịch' WHERE id = 39; -- tourism

-- 2. status_data
UPDATE status_data SET label = 'Chưa xử lý' WHERE id = 1; -- interaction: pending
UPDATE status_data SET label = 'Chưa xử lý' WHERE id = 2; -- general: pending
UPDATE status_data SET label = 'Sai số' WHERE id = 3; -- interaction: wrong_number
UPDATE status_data SET label = 'Số không đúng' WHERE id = 4; -- general: incorrect_number
UPDATE status_data SET label = 'Future' WHERE id = 5; -- interaction: future
UPDATE status_data SET label = 'Future' WHERE id = 6; -- general: future
UPDATE status_data SET label = 'Tương tác được' WHERE id = 7; -- interaction: interacted
UPDATE status_data SET label = 'Payment Completed' WHERE id = 8; -- general: payment_completed
UPDATE status_data SET label = 'Application Completed' WHERE id = 9; -- general: application_completed
UPDATE status_data SET label = 'Payment Scheduled' WHERE id = 10; -- detail: payment_scheduled
UPDATE status_data SET label = 'Following' WHERE id = 11; -- detail: following
UPDATE status_data SET label = 'Cancelled' WHERE id = 12; -- detail: cancelled
UPDATE status_data SET label = 'Cân nhắc' WHERE id = 13; -- general: considering
UPDATE status_data SET label = 'Application Scheduled' WHERE id = 14; -- detail: application_scheduled
UPDATE status_data SET label = 'Following' WHERE id = 15; -- detail: following
UPDATE status_data SET label = 'Cancelled' WHERE id = 16; -- detail: cancelled
UPDATE status_data SET label = 'Quan tâm' WHERE id = 17; -- general: interested
UPDATE status_data SET label = 'Prefers FE' WHERE id = 18; -- detail: prefers_f_e
UPDATE status_data SET label = 'Prefers Public Uni' WHERE id = 19; -- detail: prefers_public_uni
UPDATE status_data SET label = 'Prefers Colleges' WHERE id = 20; -- detail: prefers_colleges
UPDATE status_data SET label = 'Prefers Abroad' WHERE id = 21; -- detail: prefers_abroad
UPDATE status_data SET label = 'Awaiting GPA' WHERE id = 22; -- detail: awaiting_g_p_a
UPDATE status_data SET label = 'Awaiting English Test' WHERE id = 23; -- detail: awaiting_english_test
UPDATE status_data SET label = 'Awaiting Family Approval' WHERE id = 24; -- detail: awaiting_family_approval
UPDATE status_data SET label = 'Low Interesting' WHERE id = 25; -- detail: low_interesting
UPDATE status_data SET label = 'Awaiting Cut-off Scores' WHERE id = 26; -- detail: awaiting_cut_off_scores
UPDATE status_data SET label = 'Undecided Career Path' WHERE id = 27; -- detail: undecided_career_path
UPDATE status_data SET label = 'Tuition Fee Concerns' WHERE id = 28; -- detail: tuition_fee_concerns
UPDATE status_data SET label = 'Just Exploring' WHERE id = 29; -- detail: just_exploring
UPDATE status_data SET label = 'Hẹn gọi lại' WHERE id = 30; -- general: scheduled_callback
UPDATE status_data SET label = 'Chưa tương tác được' WHERE id = 31; -- interaction: not_interacted
UPDATE status_data SET label = 'Không bắt máy' WHERE id = 32; -- general: no_answer
UPDATE status_data SET label = 'Không liên lạc được' WHERE id = 33; -- general: unreachable
UPDATE status_data SET label = 'Không quan tâm' WHERE id = 34; -- interaction: not_interested
UPDATE status_data SET label = 'Không quan tâm' WHERE id = 35; -- general: not_interested
UPDATE status_data SET label = 'Chose FE' WHERE id = 36; -- detail: chose_f_e
UPDATE status_data SET label = 'Chose Public Uni' WHERE id = 37; -- detail: chose_public_uni
UPDATE status_data SET label = 'Chose Another International Uni' WHERE id = 38; -- detail: chose_another_international_uni
UPDATE status_data SET label = 'Chose Colleges' WHERE id = 39; -- detail: chose_colleges
UPDATE status_data SET label = 'Chose Studying Abroad' WHERE id = 40; -- detail: chose_studying_abroad
UPDATE status_data SET label = 'Không đạt điều kiện đầu vào' WHERE id = 41; -- detail: not_eligible
UPDATE status_data SET label = 'Major Not Suitable' WHERE id = 42; -- detail: major_not_suitable
UPDATE status_data SET label = 'English Proficiency Concerns' WHERE id = 43; -- detail: english_proficiency_concerns
UPDATE status_data SET label = 'Location Concerns' WHERE id = 44; -- detail: location_concerns
UPDATE status_data SET label = 'Not a Target Applicant' WHERE id = 45; -- detail: not_a_target_applicant
UPDATE status_data SET label = 'Stay at Current School' WHERE id = 46; -- detail: stay_at_current_school
UPDATE status_data SET label = 'Reason Unknown' WHERE id = 47; -- detail: reason_unknown
UPDATE status_data SET label = 'Tương lai' WHERE id = 48; -- general: future
UPDATE status_data SET label = '2k9' WHERE id = 49; -- detail: cohort2k9
UPDATE status_data SET label = '2k10' WHERE id = 50; -- detail: cohort2k10
UPDATE status_data SET label = 'Không đăng ký & ko đúng đối tượng tuyển sinh' WHERE id = 51; -- general: invalid_target
UPDATE status_data SET label = 'Đã đóng phí - NB' WHERE id = 52; -- general: payment_completed_nb
UPDATE status_data SET label = 'Đã nộp hồ sơ' WHERE id = 53; -- general: application_submitted
UPDATE status_data SET label = 'Hẹn nộp phí' WHERE id = 54; -- detail: scheduled_payment
UPDATE status_data SET label = 'Cân nhắc đang follow' WHERE id = 55; -- detail: considering_follow_up
UPDATE status_data SET label = 'Hủy/ Không còn quan tâm' WHERE id = 56; -- detail: cancelled_not_interested
UPDATE status_data SET label = 'Hẹn nộp hồ sơ' WHERE id = 57; -- detail: scheduled_application
UPDATE status_data SET label = 'Đang follow' WHERE id = 58; -- detail: follow_up
UPDATE status_data SET label = 'Hủy/ Không còn quan tâm' WHERE id = 59; -- detail: cancelled_not_interested
UPDATE status_data SET label = 'Quan tâm các hệ trong FE nhiều hơn' WHERE id = 60; -- detail: prefer_f_e_systems
UPDATE status_data SET label = 'Quan tâm các trường quốc tế khác hơn' WHERE id = 61; -- detail: prefer_other_international_universities
UPDATE status_data SET label = 'Quan tâm các trường công lập hơn' WHERE id = 62; -- detail: prefer_public_universities
UPDATE status_data SET label = 'Quan tâm các trường cao đẳng/ nghề' WHERE id = 63; -- detail: prefer_vocational_colleges
UPDATE status_data SET label = 'Quan tâm du học hơn' WHERE id = 64; -- detail: prefer_study_abroad
UPDATE status_data SET label = 'Chờ điểm học bạ' WHERE id = 65; -- detail: waiting_transcript_score
UPDATE status_data SET label = 'Chờ thi chứng chỉ anh văn' WHERE id = 66; -- detail: waiting_english_certificate
UPDATE status_data SET label = 'Chờ hỏi ý kiến gia đình' WHERE id = 67; -- detail: waiting_family_decision
UPDATE status_data SET label = 'Chỉ tham khảo, không quan tâm lắm' WHERE id = 68; -- detail: reference_only_low_interest
UPDATE status_data SET label = 'Chờ điểm thi THPT' WHERE id = 69; -- detail: waiting_high_school_exam_score
UPDATE status_data SET label = 'Chờ công nhận văn bằng' WHERE id = 70; -- detail: waiting_diploma_recognition
UPDATE status_data SET label = 'Phân vân học phí' WHERE id = 71; -- detail: tuition_fee_concern
UPDATE status_data SET label = 'Chưa định hướng bản thân' WHERE id = 72; -- detail: undecided_career_direction
UPDATE status_data SET label = 'Chọn ngành khác, chỉ tham khảo thêm' WHERE id = 73; -- detail: interested_in_other_major
UPDATE status_data SET label = 'Chọn các hệ khác trong FE' WHERE id = 74; -- detail: choose_other_fe_systems
UPDATE status_data SET label = 'Chọn trường công' WHERE id = 75; -- detail: choose_public_university
UPDATE status_data SET label = 'Chọn trường quốc tế khác' WHERE id = 76; -- detail: choose_other_international_university
UPDATE status_data SET label = 'Chọn cao đẳng/ học nghề' WHERE id = 77; -- detail: choose_vocational_college
UPDATE status_data SET label = 'Chọn du học' WHERE id = 78; -- detail: choose_study_abroad
UPDATE status_data SET label = 'Ngành không phù hợp' WHERE id = 79; -- detail: unsuitable_major
UPDATE status_data SET label = 'Sợ học anh văn' WHERE id = 80; -- detail: english_concern
UPDATE status_data SET label = 'Trường xa nhà' WHERE id = 81; -- detail: distance_concern
UPDATE status_data SET label = 'Học tiếp trường cũ' WHERE id = 82; -- detail: continue_current_school
UPDATE status_data SET label = 'Có kế hoạch khác' WHERE id = 83; -- detail: other_plan
UPDATE status_data SET label = 'Học phí không phù hợp' WHERE id = 84; -- detail: tuition_fee_not_suitable
UPDATE status_data SET label = 'Không chia sẻ lý do' WHERE id = 85; -- detail: reason_not_shared

-- 3. source_data
UPDATE source_data SET label = 'Online' WHERE id = 256; -- source: online
UPDATE source_data SET label = 'Offline' WHERE id = 257; -- source: offline
UPDATE source_data SET label = 'Google' WHERE id = 258; -- sourceDetail: google
UPDATE source_data SET label = 'Facebook' WHERE id = 259; -- sourceDetail: facebook
UPDATE source_data SET label = 'TikTok' WHERE id = 260; -- sourceDetail: tiktok
UPDATE source_data SET label = 'Website' WHERE id = 261; -- sourceDetail: website
UPDATE source_data SET label = 'Coccoc' WHERE id = 262; -- sourceDetail: coccoc
UPDATE source_data SET label = 'Email' WHERE id = 263; -- sourceDetail: email
UPDATE source_data SET label = 'Zalo' WHERE id = 264; -- sourceDetail: zalo
UPDATE source_data SET label = 'Tawk.to' WHERE id = 265; -- sourceDetail: tawk_to
UPDATE source_data SET label = 'Fanpage' WHERE id = 266; -- sourceDetail: fanpage
UPDATE source_data SET label = 'Others' WHERE id = 267; -- sourceDetail: others
UPDATE source_data SET label = 'Bạn bè' WHERE id = 268; -- sourceDetail: friend_relative
UPDATE source_data SET label = 'Roadshow TP' WHERE id = 269; -- sourceDetail: roadshow_tp
UPDATE source_data SET label = 'Roadshow Tỉnh' WHERE id = 270; -- sourceDetail: roadshow_tinh
UPDATE source_data SET label = 'Database' WHERE id = 271; -- sourceDetail: database
UPDATE source_data SET label = 'Holland' WHERE id = 272; -- sourceDetail: holland
UPDATE source_data SET label = 'Others' WHERE id = 273; -- sourceDetail: others
UPDATE source_data SET label = 'search brand_fpt' WHERE id = 274; -- approachMethod: search_brand_fpt
UPDATE source_data SET label = 'search brand_greenwich' WHERE id = 275; -- approachMethod: search_brand_greenwich
UPDATE source_data SET label = 'search mh2_cpa' WHERE id = 276; -- approachMethod: search_mh2_cpa
UPDATE source_data SET label = 'search sitelink_extension' WHERE id = 277; -- approachMethod: search_sitelink_extension
UPDATE source_data SET label = 'search xet_hoc_ba' WHERE id = 278; -- approachMethod: search_xet_hoc_ba
UPDATE source_data SET label = 'search xet_tuyen' WHERE id = 279; -- approachMethod: search_xet_tuyen
UPDATE source_data SET label = 'none' WHERE id = 280; -- approachMethod: none
UPDATE source_data SET label = 'CTW' WHERE id = 281; -- approachMethod: ctw
UPDATE source_data SET label = 'lead' WHERE id = 282; -- approachMethod: lead
UPDATE source_data SET label = 'CPC' WHERE id = 283; -- approachMethod: cpc
UPDATE source_data SET label = 'lead' WHERE id = 284; -- approachMethod: lead
UPDATE source_data SET label = 'banner' WHERE id = 285; -- approachMethod: banner
UPDATE source_data SET label = 'CTA course_cntt' WHERE id = 286; -- approachMethod: cta_course_cntt
UPDATE source_data SET label = 'CTA coure_dkqt' WHERE id = 287; -- approachMethod: cta_coure_dkqt
UPDATE source_data SET label = 'CTA floating_button' WHERE id = 288; -- approachMethod: cta_floating_button
UPDATE source_data SET label = 'CTA thong_bao_tuyen_sinh' WHERE id = 289; -- approachMethod: cta_thong_bao_tuyen_sinh
UPDATE source_data SET label = 'menu trac_nghiem_nghe_nghiep' WHERE id = 290; -- approachMethod: menu_trac_nghiem_nghe_nghiep
UPDATE source_data SET label = 'none' WHERE id = 291; -- approachMethod: none
UPDATE source_data SET label = 'CPC' WHERE id = 292; -- approachMethod: cpc
UPDATE source_data SET label = 'newsletter' WHERE id = 293; -- approachMethod: newsletter
UPDATE source_data SET label = 'menu tuyen_sinh' WHERE id = 294; -- approachMethod: menu_tuyen_sinh
UPDATE source_data SET label = 'zns' WHERE id = 295; -- approachMethod: zns
UPDATE source_data SET label = 'zalo' WHERE id = 296; -- approachMethod: zalo
UPDATE source_data SET label = 'none' WHERE id = 297; -- approachMethod: none
UPDATE source_data SET label = 'Đối tác/ Thầy cô' WHERE id = 298; -- approachMethod: doi_tac_thay_co
UPDATE source_data SET label = 'Khách hàng NE/ NB/ PH' WHERE id = 299; -- approachMethod: khach_hang_ne_nb_ph
UPDATE source_data SET label = 'Nội bộ CTV/ CBNV' WHERE id = 300; -- approachMethod: noi_bo_ctv_cbnv
UPDATE source_data SET label = 'other' WHERE id = 301; -- approachMethod: other
UPDATE source_data SET label = 'Tư vấn tại lớp' WHERE id = 302; -- approachMethod: tu_van_tai_lop
UPDATE source_data SET label = 'Tư vấn dưới cờ' WHERE id = 303; -- approachMethod: tu_van_duoi_co
UPDATE source_data SET label = 'Kỹ năng mềm/ Chuyên đề' WHERE id = 304; -- approachMethod: ky_nang_mem_chuyen_de
UPDATE source_data SET label = 'Gửi tài liệu' WHERE id = 305; -- approachMethod: gui_tai_lieu
UPDATE source_data SET label = 'Trao học bổng' WHERE id = 306; -- approachMethod: trao_hoc_bong
UPDATE source_data SET label = 'Đặt bàn tư vấn' WHERE id = 307; -- approachMethod: dat_ban_tu_van
UPDATE source_data SET label = 'Ngày hội do trường THPT tổ chức' WHERE id = 308; -- approachMethod: ngay_hoi_do_truong_thpt_to_chuc
UPDATE source_data SET label = 'Triển lãm tư vấn' WHERE id = 309; -- approachMethod: trien_lam_tu_van
UPDATE source_data SET label = 'Báo Giáo Dục' WHERE id = 310; -- approachMethod: bao_giao_duc
UPDATE source_data SET label = 'Báo Văn Hóa Việt' WHERE id = 311; -- approachMethod: bao_van_hoa_viet
UPDATE source_data SET label = 'Báo Thế Giới Trẻ' WHERE id = 312; -- approachMethod: bao_the_gioi_tre
UPDATE source_data SET label = 'Báo Huỳnh Anh Bình' WHERE id = 313; -- approachMethod: bao_huynh_anh_binh
UPDATE source_data SET label = 'Báo Tuổi Trẻ - Bách Khoa' WHERE id = 314; -- approachMethod: bao_tuoi_tre_bach_khoa
UPDATE source_data SET label = 'Báo Thanh Niên' WHERE id = 315; -- approachMethod: bao_thanh_nien
UPDATE source_data SET label = 'Livestream' WHERE id = 316; -- approachMethod: livestream
UPDATE source_data SET label = 'Open day' WHERE id = 317; -- approachMethod: open_day
UPDATE source_data SET label = 'Coffee Talk' WHERE id = 318; -- approachMethod: coffee_talk
UPDATE source_data SET label = 'Tư vấn tại lớp' WHERE id = 319; -- approachMethod: tu_van_tai_lop
UPDATE source_data SET label = 'Tư vấn dưới cờ' WHERE id = 320; -- approachMethod: tu_van_duoi_co
UPDATE source_data SET label = 'Kỹ năng mềm/ Chuyên đề' WHERE id = 321; -- approachMethod: ky_nang_mem_chuyen_de
UPDATE source_data SET label = 'Gửi tài liệu' WHERE id = 322; -- approachMethod: gui_tai_lieu
UPDATE source_data SET label = 'Trao học bổng' WHERE id = 323; -- approachMethod: trao_hoc_bong
UPDATE source_data SET label = 'Đặt bàn tư vấn' WHERE id = 324; -- approachMethod: dat_ban_tu_van
UPDATE source_data SET label = 'Ngày hội do trường THPT tổ chức' WHERE id = 325; -- approachMethod: ngay_hoi_do_truong_thpt_to_chuc
UPDATE source_data SET label = 'Triển lãm tư vấn' WHERE id = 326; -- approachMethod: trien_lam_tu_van
UPDATE source_data SET label = 'Báo Giáo Dục' WHERE id = 327; -- approachMethod: bao_giao_duc
UPDATE source_data SET label = 'Báo Văn Hóa Việt' WHERE id = 328; -- approachMethod: bao_van_hoa_viet
UPDATE source_data SET label = 'Báo Thế Giới Trẻ' WHERE id = 329; -- approachMethod: bao_the_gioi_tre
UPDATE source_data SET label = 'Báo Huỳnh Anh Bình' WHERE id = 330; -- approachMethod: bao_huynh_anh_binh
UPDATE source_data SET label = 'Báo Tuổi Trẻ - Bách Khoa' WHERE id = 331; -- approachMethod: bao_tuoi_tre_bach_khoa
UPDATE source_data SET label = 'Báo Thanh Niên' WHERE id = 332; -- approachMethod: bao_thanh_nien
UPDATE source_data SET label = 'Livestream' WHERE id = 333; -- approachMethod: livestream
UPDATE source_data SET label = 'Open day' WHERE id = 334; -- approachMethod: open_day
UPDATE source_data SET label = 'Coffee Talk' WHERE id = 335; -- approachMethod: coffee_talk
UPDATE source_data SET label = 'Database TP' WHERE id = 336; -- approachMethod: database_tp
UPDATE source_data SET label = 'Database Tỉnh' WHERE id = 337; -- approachMethod: database_tinh
UPDATE source_data SET label = 'Holland TP' WHERE id = 338; -- approachMethod: holland_tp
UPDATE source_data SET label = 'Holland Tỉnh' WHERE id = 339; -- approachMethod: holland_tinh
UPDATE source_data SET label = 'other' WHERE id = 340; -- approachMethod: other

COMMIT;
