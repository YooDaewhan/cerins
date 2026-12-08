// 0135: Thông báo xử lý dữ liệu cá nhân ứng viên + cửa sổ đồng ý trước khi gửi CV (chỉ vi/en).
// Căn cứ: Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 (Đ4, Đ9, Đ10, Đ25) và Nghị định 356/2025/NĐ-CP (Đ5, Đ6).
// Brian 08/12/2026: chỉ thu CV + thông tin liên hệ; lưu CV 12 tháng; đầu mối brian@cerins.net;
// nhận CV qua email/Zalo/WhatsApp; chuyển CV sang công ty mẹ ở Hàn Quốc = KHÔNG bắt buộc, không ảnh hưởng xét tuyển.

/** Đổi khi sửa nội dung thông báo – lưu kèm mỗi lần đồng ý. */
export const CONSENT_NOTICE_VERSION = "2026-12-v1";
export const CONSENT_LOCALES = ["vi", "en"] as const;
export const PRIVACY_CONTACT = "brian@cerins.net";

// TODO(0135): Brian cung cấp tên pháp nhân công ty mẹ + ngày hiệu lực trước khi cài.
const PARENT_COMPANY = { vi: "[TÊN CÔNG TY MẸ]", en: "[PARENT COMPANY NAME]" };
const EFFECTIVE_DATE = { vi: "…/…/2026", en: "…/…/2026" };

export type ConsentChannel = "email" | "zalo" | "whatsapp";

export interface NoticeSection {
  title: string;
  /** đoạn văn; chuỗi bắt đầu bằng "• " = một dòng gạch đầu dòng */
  body: string[];
  box?: string;
  consents?: { title: string; tag: string; required: boolean; text: string }[];
}

export interface ConsentText {
  pageTitle: string;
  lead: string;
  sections: NoticeSection[];
  effective: string;
  // ô trên trang Tuyển Dụng
  boxTitle: string;
  boxText: string;
  boxLink: string;
  // cửa sổ đồng ý
  modalTitle: string;
  scrollHint: string;
  agree: [string, string, string];
  required: string;
  optional: string;
  btnNo: string;
  btnYes: string;
  sending: string;
  error: string;
  doneTitle: string;
  doneText: string;
  codeLabel: string;
  copy: string;
  copied: string;
  open: Record<ConsentChannel, string>;
  zaloNote: string;
  mailSubject: string;
  waText: string;
  close: string;
}

const CONTROLLER = {
  vi: "Công ty TNHH CERINS Việt Nam · Mã số thuế 0318766195\nPhòng A4.4, Tầng 4, Block A, Tòa Jamona Heights, 210 Bùi Văn Ba, phường Tân Thuận, Thành phố Hồ Chí Minh",
  en: "CERINS Vietnam Company Limited · Tax code 0318766195\nRoom A4.4, 4th floor, Block A, Jamona Heights building, 210 Bui Van Ba, Tan Thuan ward, Ho Chi Minh City",
};

export const CONSENT_TEXT: Record<(typeof CONSENT_LOCALES)[number], ConsentText> = {
  vi: {
    pageTitle: "Thông Báo Xử Lý Dữ Liệu Cá Nhân Ứng Viên",
    lead: "Thông báo này cho biết Công ty TNHH CERINS Việt Nam xử lý dữ liệu cá nhân của người gửi CV ứng tuyển hoặc đăng ký cộng tác như thế nào, theo Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15 và Nghị định số 356/2025/NĐ-CP.",
    sections: [
      { title: "Bên Kiểm Soát Dữ Liệu", body: [], box: CONTROLLER.vi },
      {
        title: "Dữ Liệu Chúng Tôi Thu Thập",
        body: [
          "Ở bước ứng tuyển, chúng tôi chỉ thu thập:",
          "• CV (hồ sơ kinh nghiệm, bằng cấp, chứng chỉ bạn tự ghi trong CV);",
          "• Thông tin liên hệ: họ tên, số điện thoại, email, tài khoản Zalo hoặc WhatsApp bạn dùng để gửi CV.",
          "Chúng tôi không yêu cầu ảnh căn cước, hộ chiếu, thông tin sức khỏe, tài khoản ngân hàng hay dữ liệu cá nhân nhạy cảm khác. Vui lòng không đưa các thông tin này vào CV.",
        ],
      },
      {
        title: "Mục Đích Và Sự Đồng Ý",
        body: [
          "Bạn đồng ý riêng cho từng mục đích dưới đây:",
          "Chúng tôi không dùng dữ liệu của bạn cho quảng cáo, không mua bán dữ liệu. Sự im lặng hoặc không trả lời không được coi là đồng ý.",
        ],
        consents: [
          { title: "Xem xét hồ sơ", tag: "Cần để xét tuyển", required: true, text: "Xem xét CV, liên hệ trao đổi, phỏng vấn cho vị trí bạn ứng tuyển hoặc đăng ký cộng tác." },
          { title: "Lưu CV 12 tháng", tag: "Không bắt buộc", required: false, text: "Giữ CV 12 tháng kể từ ngày nhận để liên hệ khi có vị trí phù hợp khác." },
          {
            title: "Chuyển CV cho công ty mẹ tại Hàn Quốc",
            tag: "Không bắt buộc",
            required: false,
            text: `Gửi CV và thông tin liên hệ cho ${PARENT_COMPANY.vi}, Seoul, Hàn Quốc. Việc này không ảnh hưởng đến kết quả xét tuyển.`,
          },
        ],
      },
      {
        title: "Cách Xin Đồng Ý",
        body: [
          "Trước khi gửi CV qua Zalo, WhatsApp hoặc email trên trang Tuyển Dụng, bạn đọc thông báo này và chọn đồng ý cho từng mục. Hệ thống ghi lại lựa chọn, thời điểm đồng ý và một mã đồng ý; bạn ghi mã này trong email hoặc tin nhắn gửi CV để chúng tôi đối chiếu. Nếu bạn không đồng ý mục \"Xem xét hồ sơ\", chúng tôi không nhận và không xem xét CV.",
        ],
      },
      {
        title: "Kênh Nhận CV",
        body: [
          "Email hr@cerins.net, Zalo và WhatsApp số +84 976 355 425. WhatsApp là nền tảng đặt ở nước ngoài; nếu không muốn dữ liệu đi qua nền tảng nước ngoài, bạn có thể gửi CV qua email hoặc Zalo.",
        ],
      },
      {
        title: "Ai Được Xem Dữ Liệu",
        body: [
          "Chỉ người phụ trách tuyển dụng và người quản lý trực tiếp của vị trí tuyển dụng tại CERINS Việt Nam; công ty mẹ tại Hàn Quốc chỉ khi bạn đồng ý mục chuyển CV.",
        ],
      },
      {
        title: "Thời Gian Lưu",
        body: [
          "• Không trúng tuyển và không đồng ý lưu CV: xóa CV khi có kết quả xét tuyển.",
          "• Đồng ý lưu CV: lưu 12 tháng kể từ ngày nhận, sau đó xóa.",
          "• Trúng tuyển hoặc ký hợp đồng cộng tác: dữ liệu được chuyển sang hồ sơ nhân sự và xử lý theo thỏa thuận ký khi hợp tác.",
        ],
      },
      {
        title: "Quyền Của Bạn",
        body: [
          "Bạn có quyền được biết về việc xử lý dữ liệu; đồng ý, không đồng ý hoặc rút lại sự đồng ý; xem, chỉnh sửa; yêu cầu cung cấp, xóa, hạn chế xử lý hoặc phản đối xử lý dữ liệu; khiếu nại, tố cáo, khởi kiện, yêu cầu bồi thường theo quy định của pháp luật.",
        ],
        box: `Gửi yêu cầu bằng email đến ${PRIVACY_CONTACT}. Chúng tôi phản hồi trong 02 ngày làm việc; xóa dữ liệu trong 20 ngày, ngừng xử lý trong 15 ngày, chỉnh sửa trong 10 ngày kể từ khi nhận yêu cầu (Điều 5 Nghị định 356/2025/NĐ-CP). Việc rút lại sự đồng ý không ảnh hưởng đến việc xử lý đã thực hiện trước đó.`,
      },
      {
        title: "Bảo Mật",
        body: [
          "CV được lưu ở nơi chỉ người có trách nhiệm truy cập được. Nếu xảy ra sự cố lộ, mất dữ liệu, chúng tôi thông báo theo quy định của pháp luật.",
        ],
      },
    ],
    effective: `Có hiệu lực từ ngày ${EFFECTIVE_DATE.vi}.`,
    boxTitle: "Bảo Vệ Dữ Liệu Cá Nhân Ứng Viên",
    boxText:
      "Khi bạn gửi CV qua email, Zalo hoặc WhatsApp, CERINS Việt Nam chỉ thu thập CV và thông tin liên hệ để xem xét hồ sơ. Khi bấm Zalo, WhatsApp hoặc email, bạn sẽ được đọc thông báo và chọn đồng ý trước khi gửi CV.",
    boxLink: "Xem Thông Báo Xử Lý Dữ Liệu Cá Nhân Ứng Viên",
    modalTitle: "Đồng Ý Xử Lý Dữ Liệu Cá Nhân",
    scrollHint: "↓ Vui lòng cuộn đọc hết thông báo để tiếp tục",
    agree: [
      "Tôi đồng ý để CERINS Việt Nam xem xét CV và liên hệ với tôi về vị trí ứng tuyển",
      "Tôi đồng ý để CERINS Việt Nam lưu CV 12 tháng",
      "Tôi đồng ý để CERINS Việt Nam chuyển CV cho công ty mẹ tại Hàn Quốc",
    ],
    required: "(bắt buộc)",
    optional: "(không bắt buộc)",
    btnNo: "Không Đồng Ý",
    btnYes: "Đồng Ý Và Gửi CV",
    sending: "Đang ghi nhận…",
    error: "Không ghi nhận được, vui lòng thử lại.",
    doneTitle: "Đã Ghi Nhận Sự Đồng Ý",
    doneText: "Vui lòng ghi mã đồng ý dưới đây trong email hoặc tin nhắn gửi CV.",
    codeLabel: "Mã đồng ý",
    copy: "Sao Chép Mã",
    copied: "Đã Sao Chép",
    open: { email: "Mở Email Gửi CV", zalo: "Mở Zalo Gửi CV", whatsapp: "Mở WhatsApp Gửi CV" },
    zaloNote: "Zalo không điền sẵn tin nhắn: vui lòng dán mã đồng ý vào tin nhắn gửi CV.",
    mailSubject: "Ứng tuyển – Mã đồng ý",
    waText: "Chào CERINS, tôi gửi CV ứng tuyển. Mã đồng ý:",
    close: "Đóng",
  },
  en: {
    pageTitle: "Candidate Personal Data Notice",
    lead: "This notice explains how CERINS Vietnam Company Limited processes the personal data of people who send a CV to apply for a job or to work with us as a freelance associate, under the Law on Personal Data Protection No. 91/2025/QH15 and Decree No. 356/2025/ND-CP of Vietnam.",
    sections: [
      { title: "Data Controller", body: [], box: CONTROLLER.en },
      {
        title: "Data We Collect",
        body: [
          "At the application stage we only collect:",
          "• Your CV (experience, degrees and certificates you include in it);",
          "• Contact details: name, phone number, email, and the Zalo or WhatsApp account you use to send your CV.",
          "We do not ask for ID card or passport images, health information, bank account details or other sensitive personal data. Please do not include them in your CV.",
        ],
      },
      {
        title: "Purposes And Consent",
        body: [
          "You give separate consent for each purpose below:",
          "We do not use your data for advertising and we never sell data. Silence or no reply is not consent.",
        ],
        consents: [
          { title: "Reviewing your application", tag: "Needed to apply", required: true, text: "Reviewing your CV, contacting you and interviewing you for the role you apply for or the associate role you register for." },
          { title: "Keeping your CV for 12 months", tag: "Optional", required: false, text: "Keeping your CV for 12 months from receipt to contact you about other suitable roles." },
          {
            title: "Sending your CV to our parent company in Korea",
            tag: "Optional",
            required: false,
            text: `Sending your CV and contact details to ${PARENT_COMPANY.en}, Seoul, Korea. This does not affect the outcome of your application.`,
          },
        ],
      },
      {
        title: "How We Ask For Consent",
        body: [
          "Before you send your CV by Zalo, WhatsApp or email from our Careers page, you read this notice and choose to consent to each purpose. We record your choices, the time of consent and a consent code; please include this code in the email or message with your CV so we can match them. If you do not consent to \"Reviewing your application\", we will not accept or review your CV.",
        ],
      },
      {
        title: "How We Receive CVs",
        body: [
          "Email hr@cerins.net, Zalo and WhatsApp +84 976 355 425. WhatsApp is a platform located outside Vietnam; if you prefer your data not to pass through a foreign platform, please send your CV by email or Zalo.",
        ],
      },
      {
        title: "Who Can See Your Data",
        body: [
          "Only the staff in charge of recruitment and the direct manager of the role at CERINS Vietnam; our parent company in Korea only if you consent to that transfer.",
        ],
      },
      {
        title: "How Long We Keep It",
        body: [
          "• Not selected and no consent to keep your CV: deleted once the selection result is known.",
          "• Consent to keep your CV: kept for 12 months from receipt, then deleted.",
          "• Selected or signing a collaboration contract: your data moves to the personnel file and is processed under the agreement signed at that time.",
        ],
      },
      {
        title: "Your Rights",
        body: [
          "You have the right to be informed about the processing; to consent, refuse or withdraw consent; to view and correct your data; to request a copy, erasure or restriction of processing, or to object to processing; and to complain, denounce, sue and claim compensation as provided by law.",
        ],
        box: `Send requests by email to ${PRIVACY_CONTACT}. We reply within 2 working days, erase data within 20 days, stop processing within 15 days and correct data within 10 days of receiving the request (Article 5, Decree 356/2025/ND-CP). Withdrawing consent does not affect processing carried out before the withdrawal.`,
      },
      {
        title: "Security",
        body: [
          "CVs are stored where only responsible staff can access them. In the event of a data leak or loss, we will give notice as required by law.",
        ],
      },
    ],
    effective: `Effective from ${EFFECTIVE_DATE.en}. The Vietnamese version prevails in case of discrepancy.`,
    boxTitle: "Candidate Personal Data Protection",
    boxText:
      "When you send your CV by email, Zalo or WhatsApp, CERINS Vietnam only collects your CV and contact details to review your application. When you click Zalo, WhatsApp or email, you will read our notice and choose to consent before sending your CV.",
    boxLink: "Read The Candidate Personal Data Notice",
    modalTitle: "Consent To Personal Data Processing",
    scrollHint: "↓ Please scroll to the end of the notice to continue",
    agree: [
      "I consent to CERINS Vietnam reviewing my CV and contacting me about the role",
      "I consent to CERINS Vietnam keeping my CV for 12 months",
      "I consent to CERINS Vietnam sending my CV to its parent company in Korea",
    ],
    required: "(required)",
    optional: "(optional)",
    btnNo: "I Do Not Agree",
    btnYes: "Agree And Send CV",
    sending: "Recording…",
    error: "Could not record your consent, please try again.",
    doneTitle: "Your Consent Has Been Recorded",
    doneText: "Please include the consent code below in the email or message with your CV.",
    codeLabel: "Consent code",
    copy: "Copy Code",
    copied: "Copied",
    open: { email: "Open Email To Send CV", zalo: "Open Zalo To Send CV", whatsapp: "Open WhatsApp To Send CV" },
    zaloNote: "Zalo cannot pre-fill messages: please paste the consent code into your message.",
    mailSubject: "Application – Consent code",
    waText: "Hello CERINS, I am sending my CV. Consent code:",
    close: "Close",
  },
};

export function consentText(locale: string): ConsentText | null {
  return (CONSENT_TEXT as Record<string, ConsentText>)[locale] ?? null;
}
