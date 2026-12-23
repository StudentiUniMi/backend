// @generated automatically by Diesel CLI.

pub mod sql_types {
    #[derive(Clone, diesel::query_builder::QueryId, diesel::sql_types::SqlType)]
    #[diesel(postgres_type(name = "roles"))]
    #[diesel(enum_type)]
    pub struct Roles;
}

pub mod rust_types {
    #[derive(Clone, Copy, Debug, Eq, PartialEq, diesel::types::Enum)]
    #[diesel(sql_type = super::sql_types::Roles)]
    pub enum Roles {
        #[diesel(rename = "superadministrator")]
        Superadministrator,
        #[diesel(rename = "administrator")]
        Administrator,
        #[diesel(rename = "moderator")]
        Moderator,
        #[diesel(rename = "professor")]
        Professor,
        #[diesel(rename = "representative")]
        Representative,
    }
}

diesel::table! {
    course (id) {
        id -> Int8,
        #[max_length = 128]
        name -> Varchar,
        cfu -> Int2,
        #[max_length = 128]
        wiki_link -> Nullable<Varchar>,
        group_id -> Nullable<Int8>,
        #[max_length = 200]
        slug_unimi -> Nullable<Varchar>,
        professor_id -> Nullable<Int8>,
    }
}

diesel::table! {
    course_degree (id) {
        id -> Int8,
        year -> Int2,
        semester -> Int2,
        course_id -> Int8,
        degree_id -> Int8,
    }
}

diesel::table! {
    courselink (id) {
        id -> Int8,
        #[max_length = 32]
        name -> Varchar,
        #[max_length = 200]
        url -> Varchar,
        course_id -> Int8,
    }
}

diesel::table! {
    degree (id) {
        id -> Int8,
        #[max_length = 128]
        name -> Varchar,
        #[sql_name = "type"]
        #[max_length = 1]
        type_ -> Varchar,
        department_id -> Int8,
        #[max_length = 64]
        slug -> Varchar,
        group_id -> Nullable<Int8>,
        #[max_length = 64]
        icon -> Nullable<Varchar>,
    }
}

diesel::table! {
    department (id) {
        id -> Int8,
        #[max_length = 128]
        name -> Varchar,
        #[max_length = 64]
        icon -> Nullable<Varchar>,
        #[max_length = 64]
        slug -> Varchar,
    }
}

diesel::table! {
    featured_group (id) {
        id -> Int8,
        #[max_length = 150]
        name -> Varchar,
        #[max_length = 150]
        description -> Varchar,
        #[max_length = 2]
        category -> Varchar,
        #[max_length = 200]
        image_url -> Nullable<Varchar>,
        #[max_length = 200]
        external_url -> Nullable<Varchar>,
        #[max_length = 16]
        button_name -> Nullable<Varchar>,
        group_id -> Nullable<Int8>,
        #[max_length = 150]
        description_en -> Nullable<Varchar>,
        #[max_length = 150]
        description_it -> Nullable<Varchar>,
        #[max_length = 150]
        name_en -> Nullable<Varchar>,
        #[max_length = 150]
        name_it -> Nullable<Varchar>,
        #[max_length = 16]
        button_name_en -> Nullable<Varchar>,
        #[max_length = 16]
        button_name_it -> Nullable<Varchar>,
        order -> Int4,
    }
}

diesel::table! {
    use diesel::sql_types::*;
    use super::sql_types::Roles;

    privilages (id) {
        id -> Int8,
        all_groups -> Bool,
        moderation_info -> Nullable<Bool>,
        moderation_del -> Nullable<Bool>,
        moderation_warn -> Nullable<Bool>,
        moderation_kick -> Nullable<Bool>,
        moderation_ban -> Nullable<Bool>,
        moderation_mute -> Nullable<Bool>,
        moderation_free -> Nullable<Bool>,
        moderation_superban -> Nullable<Bool>,
        moderation_superfree -> Nullable<Bool>,
        can_change_info -> Nullable<Bool>,
        can_invite_users -> Nullable<Bool>,
        can_pin_messages -> Nullable<Bool>,
        can_manage_chat -> Nullable<Bool>,
        can_delete_messages -> Nullable<Bool>,
        can_manage_voice_chats -> Nullable<Bool>,
        can_restrict_members -> Nullable<Bool>,
        can_promote_members -> Nullable<Bool>,
        tg_user_id -> Int8,
        extra_groups -> Bool,
        #[max_length = 16]
        custom_title_override -> Nullable<Varchar>,
        moderation_revoke_invite -> Nullable<Bool>,
        role -> Nullable<Roles>,
    }
}

diesel::table! {
    privilages_degrees (id) {
        id -> Int8,
        baserole_id -> Int8,
        degree_id -> Int8,
    }
}

diesel::table! {
    professor (id) {
        id -> Int8,
        #[max_length = 64]
        first_name -> Varchar,
        #[max_length = 64]
        last_name -> Varchar,
        #[max_length = 256]
        url -> Nullable<Varchar>,
    }
}

diesel::table! {
    representative (id) {
        id -> Int8,
        #[max_length = 64]
        degree_name -> Varchar,
        department_id -> Int8,
        tguser_id -> Int8,
    }
}

diesel::table! {
    telegrambot_blacklisteduser (user_id) {
        user_id -> Int8,
        #[max_length = 2]
        source -> Varchar,
    }
}

diesel::table! {
    telegrambot_botwhitelist (id) {
        id -> Int8,
        #[max_length = 64]
        username -> Varchar,
        whitelisted_by_id -> Nullable<Int8>,
    }
}

diesel::table! {
    telegrambot_group (id) {
        id -> Int8,
        #[max_length = 512]
        title -> Varchar,
        description -> Nullable<Text>,
        #[max_length = 100]
        profile_picture -> Nullable<Varchar>,
        #[max_length = 128]
        invite_link -> Nullable<Varchar>,
        owner_id -> Nullable<Int8>,
        bot_id -> Nullable<Int4>,
        welcome_model -> Nullable<Text>,
        ignore_admin_tagging -> Bool,
        #[max_length = 3]
        language -> Nullable<Varchar>,
        welcome_model_en -> Nullable<Text>,
        welcome_model_it -> Nullable<Text>,
    }
}

diesel::table! {
    telegrambot_groupmembership (id) {
        id -> Int8,
        group_id -> Int8,
        user_id -> Int8,
        last_seen -> Timestamptz,
        messages_count -> Int4,
        #[max_length = 16]
        status -> Varchar,
    }
}

diesel::table! {
    telegrambot_messagefilter (id) {
        id -> Int8,
        text -> Text,
        match_type -> Int4,
        notify -> Bool,
        delete -> Bool,
        mute -> Bool,
        ban -> Bool,
        superban -> Bool,
    }
}

diesel::table! {
    telegrambot_telegrambot (id) {
        #[max_length = 64]
        token -> Varchar,
        notes -> Nullable<Text>,
        #[max_length = 32]
        username -> Varchar,
        id -> Int4,
    }
}

diesel::table! {
    telegrambot_telegramlog (id) {
        id -> Int8,
        event -> Int4,
        reason -> Nullable<Text>,
        message -> Nullable<Text>,
        timestamp -> Timestamptz,
        chat_id -> Nullable<Int8>,
        issuer_id -> Nullable<Int8>,
        target_id -> Nullable<Int8>,
        message_deleted -> Nullable<Bool>,
    }
}

diesel::table! {
    telegrambot_telegramuserbot (user_id) {
        user_id -> Int8,
        active -> Bool,
        group_count -> Int4,
        last_used -> Timestamptz,
        #[max_length = 100]
        session_file -> Varchar,
    }
}

diesel::table! {
    telegrambot_user (id) {
        id -> Int8,
        #[max_length = 256]
        first_name -> Varchar,
        #[max_length = 256]
        last_name -> Nullable<Varchar>,
        reputation -> Int4,
        warn_count -> Int4,
        banned -> Bool,
        permissions_level -> Int4,
        last_seen -> Timestamptz,
        #[max_length = 64]
        username -> Nullable<Varchar>,
        #[max_length = 3]
        language -> Nullable<Varchar>,
    }
}

diesel::joinable!(course -> professor (professor_id));
diesel::joinable!(course -> telegrambot_group (group_id));
diesel::joinable!(course_degree -> course (course_id));
diesel::joinable!(course_degree -> degree (degree_id));
diesel::joinable!(courselink -> course (course_id));
diesel::joinable!(degree -> department (department_id));
diesel::joinable!(degree -> telegrambot_group (group_id));
diesel::joinable!(featured_group -> telegrambot_group (group_id));
diesel::joinable!(privilages -> telegrambot_user (tg_user_id));
diesel::joinable!(privilages_degrees -> degree (degree_id));
diesel::joinable!(privilages_degrees -> privilages (baserole_id));
diesel::joinable!(representative -> department (department_id));
diesel::joinable!(representative -> telegrambot_user (tguser_id));
diesel::joinable!(telegrambot_botwhitelist -> telegrambot_user (whitelisted_by_id));
diesel::joinable!(telegrambot_group -> telegrambot_telegrambot (bot_id));
diesel::joinable!(telegrambot_group -> telegrambot_user (owner_id));
diesel::joinable!(telegrambot_groupmembership -> telegrambot_group (group_id));
diesel::joinable!(telegrambot_groupmembership -> telegrambot_user (user_id));
diesel::joinable!(telegrambot_telegramlog -> telegrambot_group (chat_id));
diesel::joinable!(telegrambot_telegramuserbot -> telegrambot_user (user_id));

diesel::allow_tables_to_appear_in_same_query!(
    course,
    course_degree,
    courselink,
    degree,
    department,
    featured_group,
    privilages,
    privilages_degrees,
    professor,
    representative,
    telegrambot_blacklisteduser,
    telegrambot_botwhitelist,
    telegrambot_group,
    telegrambot_groupmembership,
    telegrambot_messagefilter,
    telegrambot_telegrambot,
    telegrambot_telegramlog,
    telegrambot_telegramuserbot,
    telegrambot_user,
);
