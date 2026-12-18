import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "090",
  "slug": "dgt-online-game-g1-g234-compliance",
  "title": "Thủ tục cấp phép và thông báo phát hành trò chơi điện tử G1, G2, G3, G4",
  "description": "Hướng dẫn phân loại trò chơi điện tử trên mạng (G1, G2, G3, G4), xin Giấy phép cung cấp dịch vụ trò chơi điện tử, quyết định phê duyệt nội dung kịch bản G1 và giấy xác nhận thông báo phát hành G2, G3, G4 theo NĐ 147/2024/NĐ-CP.",
  "category": "TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Tài liệu thiết kế game (GDD)",
      "detail": "Mô tả cơ chế tương tác (PvP/PvE, chat, giao dịch vật phẩm), cốt truyện, hình ảnh nhân vật và bản đồ trong game."
    },
    {
      "field": "Hồ sơ bản quyền game",
      "detail": "Giấy chứng nhận đăng ký quyền tác giả hoặc Hợp đồng ủy quyền/li-xăng phát hành tại Việt Nam từ studio nước ngoài."
    },
    {
      "field": "Hạ tầng kỹ thuật & thanh toán",
      "detail": "Phương án đặt máy chủ tại Việt Nam, hệ thống xác thực SĐT, đếm giờ chơi trẻ em và kết nối cổng thanh toán hợp pháp."
    },
    {
      "field": "Thông tin doanh nghiệp phát hành",
      "detail": "ĐKKD có ngành nghề cung cấp dịch vụ trò chơi điện tử trên mạng, nhân sự quản trị và phương án kỹ thuật."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại chính xác nhóm game G1, G2, G3 hay G4",
      "actions": [
        "Xác định game G1 (nhiều người chơi tương tác với nhau thông qua hệ thống máy chủ của doanh nghiệp), G2 (chỉ tương tác giữa người chơi và máy chủ), G3 (nhiều người chơi nhưng không qua máy chủ), G4 (tải về chơi offline).",
        "Rà soát nội dung game loại bỏ yếu tố xuyên tạc lịch sử, bạo lực cực đoan, bản đồ sai lệch chủ quyền hoặc cơ chế giống cờ bạc/đổi thưởng."
      ]
    },
    {
      "stepTitle": "Xin Giấy phép/Giấy chứng nhận cung cấp dịch vụ trò chơi điện tử",
      "actions": [
        "Đối với G1: Xin Giấy phép cung cấp dịch vụ trò chơi điện tử G1 trên mạng (thẩm định kỹ thuật và nhân sự).",
        "Đối với G2, G3, G4: Xin Giấy chứng nhận đăng ký cung cấp dịch vụ trò chơi điện tử G2, G3, G4."
      ]
    },
    {
      "stepTitle": "Xin Quyết định phê duyệt nội dung kịch bản (G1) hoặc Thông báo phát hành (G2/G3/G4)",
      "actions": [
        "Chuẩn bị bản mô tả kịch bản chi tiết, ảnh chụp màn hình, video gameplay và bản cam kết tuân thủ gửi Cục PTTH&TTĐT.",
        "Với G1: Chờ Quyết định phê duyệt nội dung, kịch bản từng trò chơi; với G2/G3/G4: Nộp hồ sơ thông báo phát hành và nhận Giấy xác nhận."
      ]
    },
    {
      "stepTitle": "Tích hợp kỹ thuật bắt buộc trong game trước khi mở server",
      "actions": [
        "Cài đặt hệ thống kiểm soát thời gian chơi cho người dưới 18 tuổi, hiển thị khuyến cáo Chơi quá 180 phút một ngày sẽ ảnh hưởng xấu đến sức khỏe.",
        "Gắn nhãn phân loại độ tuổi (00+, 12+, 16+, 18+) và số Quyết định/Giấy xác nhận ở màn hình khởi động và trên App Store/Google Play."
      ]
    },
    {
      "stepTitle": "Công bố phát hành và báo cáo định kỳ",
      "actions": [
        "Đưa game lên store chính thức kèm thông tin giấy phép để tránh bị Apple/Google gỡ app tại thị trường Việt Nam.",
        "Thực hiện báo cáo hoạt động phát hành game định kỳ 6 tháng/lần và hằng năm theo quy định."
      ]
    }
  ],
  "rules": [
    "Quy tắc phân loại G1: Chỉ cần có tương tác giữa người chơi với nhau (PvP, bang hội, chat thế giới, đấu hạng trực tiếp) qua server -> Bắt buộc quy trình G1.",
    "Giới hạn giờ chơi dưới 18 tuổi: Tối đa 60 phút/ngày cho mỗi game và tổng không quá 180 phút/ngày cho tất cả game của nhà phát hành.",
    "Quy tắc Store: Mọi game phát hành tại Việt Nam trên App Store/Google Play bắt buộc phải khai báo số Quyết định G1 hoặc Giấy xác nhận G2/G3/G4."
  ],
  "pitfalls": [
    "Phát hành game có tính năng PvP/bảng xếp hạng trực tuyến nhưng lại khai báo là game G2/G4 để né thủ tục phê duyệt kịch bản G1.",
    "Quên kiểm tra kỹ bản đồ, trang phục hoặc lời thoại trong game nhập khẩu từ nước ngoài dẫn đến bị từ chối cấp phép.",
    "Tích hợp cổng nạp tiền (in-app purchase) hoặc thẻ cào nhưng chưa có Quyết định phê duyệt nội dung game."
  ],
  "checklist": [
    "Bảng phân loại nhóm game (G1/G2/G3/G4) và báo cáo rà soát nội dung nhạy cảm trong game.",
    "Hồ sơ xin Giấy phép/Giấy chứng nhận cung cấp dịch vụ trò chơi điện tử theo NĐ 147/2024/NĐ-CP.",
    "Hồ sơ phê duyệt kịch bản game G1 hoặc Thông báo phát hành game G2/G3/G4 kèm video/ảnh gameplay.",
    "Checklist tích hợp kỹ thuật trong game (xác thực SĐT, đếm giờ chơi <18 tuổi, nhãn độ tuổi, khuyến cáo sức khỏe)."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
