//
//  Article.swift
//  Nebula
//
//  Created by Maria Wilfling on 21.03.25.
//

import shared

struct Article: Equatable, Hashable {
    let title: String
    let items: [ArticleItem]
}

extension Article {
    static let fakeNews = Article(
        title: String(\.faq_fake_news_title),
        items: [.paragraph(String(\.faq_fake_news_text))]
    )

    static let financing = Article(
        title: String(\.faq_financing_title),
        items: [
            .paragraph(String(\.faq_financing_text)),
            .image(.init(SharedRes.images().bmbf_logo, headline: String(\.faq_financing_supported_by)))
        ]
    )

    static let partners = Article(
        title: String(\.faq_partner_title),
        items: [
            .paragraph(String(\.faq_partner_text)),
            .image(.init(SharedRes.images().tu_darmstadt)),
            .image(.init(SharedRes.images().uni_siegen)),
            .image(.init(SharedRes.images().uni_bonn_rhein_sieg)),
            .image(.init(SharedRes.images().uni_paderborn)),
            .image(.init(SharedRes.images().nanogiants))
        ]
    )

    static let appFunctionality = Article(
        title: String(\.faq_app_functionality_title),
        items: [
            .paragraph(String(\.faq_app_functionality_paragraph_1_1)),
            .paragraph(String(\.faq_app_functionality_paragraph_1_2)),
            .header(String(\.faq_app_functionality_headline_1)),
            .paragraph(String(\.faq_app_functionality_paragraph_2)),
            .header(String(\.faq_app_functionality_headline_2)),
            .paragraph(String(\.faq_app_functionality_paragraph_3)),
            .header(String(\.faq_app_functionality_headline_3)),
            .paragraph(String(\.faq_app_functionality_paragraph_4)),
            .header(String(\.faq_app_functionality_headline_4)),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_1),
                    text: String(\.faq_app_functionality_infobox_text_1),
                    resource: SharedRes.images().infobox_1_suspicious_source
                )
            ),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_2),
                    text: String(\.faq_app_functionality_infobox_text_2),
                    resource: SharedRes.images().infobox_2_missin_source
                )
            ),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_3),
                    text: String(\.faq_app_functionality_infobox_text_3),
                    resource: SharedRes.images().infobox_3_conspiracy_narrative
                )
            ),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_4),
                    text: String(\.faq_app_functionality_infobox_text_4),
                    resource: SharedRes.images().infobox_4_strong_emotions
                )
            ),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_5),
                    text: String(\.faq_app_functionality_infobox_text_5),
                    resource: SharedRes.images().infobox_5_wrong_context
                )
            ),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_6),
                    text: String(\.faq_app_functionality_infobox_text_6),
                    resource: SharedRes.images().infobox_6_humour_or_irony
                )
            ),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_7),
                    text: String(\.faq_app_functionality_infobox_text_7),
                    resource: SharedRes.images().infobox_7_conspicuous_presentation
                )
            ),
            .infoBox(
                ArticleInfoBox(
                    title: String(\.faq_app_functionality_infobox_title_8),
                    text: String(\.faq_app_functionality_infobox_text_8),
                    resource: SharedRes.images().infobox_8_error_in_text
                )
            )
        ]
    )
}
