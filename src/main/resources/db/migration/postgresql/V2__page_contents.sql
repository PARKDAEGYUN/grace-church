CREATE TABLE page_contents (
    slug        VARCHAR(80)  NOT NULL PRIMARY KEY,
    title       VARCHAR(200) NOT NULL,
    body_html   TEXT         NOT NULL,
    updated_at  TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
