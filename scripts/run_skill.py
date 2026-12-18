#!/usr/bin/env python3
"""Python runner and input validator for dgt-online-game-g1-g234-compliance."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
