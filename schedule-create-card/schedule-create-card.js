/*!
 * 智友调度数智秘书 - 日程创建卡片
 * 前端外部文件（YonBIP 脚本管理上传）
 *
 * 依赖：schedule-create-card.css（同目录，需一并上传）
 * 用法：
 *   在页面容器上挂载：
 *     ScheduleCreateCard.mount('#container', {
 *       data: { ...可选初始数据... },
 *       onCreate: function(payload) { /* 回调，payload 为创建日程参数 *\/ }
 *     });
 */

(function (global) {
  "use strict";

  var VERSION = "1.0.0";
  var ROOT = "scc";

  /* ============================================================
   * 默认文案与数据结构
   * ========================================================== */
  var DEFAULT_DATA = {
    title: "开会讨论智能体构建",
    organizer: "雷蒙宇",
    memberCount: 1,
    location: "1C110",
    locationOnline: false, // 地点是否线上会议
    meetingType: "无视频会议",
    dateText: "11-21（周五）",
    timeText: "10:00~11:00",
    slotStatus: "均可参会",
    slotFree: false, // 该时段是否空闲（决定状态颜色）
    buttons: {
      viewBusy: "看忙闲改时间",
      consultTime: "征询时间",
      create: "创建日程"
    }
  };

  /* ============================================================
   * 工具函数
   * ========================================================== */
  function $(sel, parent) {
    return (parent || document).querySelector(sel);
  }

  function el(tag, className, text) {
    var node = document.createElement(tag);
    if (className) node.className = className;
    if (text != null) node.textContent = text;
    return node;
  }

  function escapeHtml(str) {
    if (str == null) return "";
    return String(str)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  }

  /* ============================================================
   * 卡片构造
   * ========================================================== */
  function createCard(options) {
    var opts = options || {};
    var data = opts.data || DEFAULT_DATA;
    var onCreate = typeof opts.onCreate === "function" ? opts.onCreate : null;

    var root = el("div", ROOT + "-card");
    root.setAttribute("data-scc", "card");

    /* ---- 顶部 AI 头 ---- */
    var header = el("div", ROOT + "-ai-header");
    header.appendChild(el("span", null, "AI"));
    header.appendChild(el("span", null, "思考过程"));
    var caret = el("span", ROOT + "-caret", "▾");
    header.appendChild(caret);

    /* ---- 主体 ---- */
    var body = el("div", ROOT + "-body");

    // 标题行
    body.appendChild(makeRow("📄", data.title));

    // 参会人行（可点击）
    var memberText = (data.organizer || "") + " · " + (data.memberCount || 1) + "人";
    var memberRow = makeRow("👤", memberText, true, "1人");
    memberRow.querySelector("." + ROOT + "-row-arrow").textContent = "›";
    body.appendChild(memberRow);

    // 地点行
    var locText = data.location || "";
    var locIcon = data.locationOnline ? "📹" : "📍";
    body.appendChild(makeRow(locIcon, locText));

    // 会议类型行
    body.appendChild(makeRow("📹", data.meetingType || "无视频会议", true));

    /* ---- 日程时间段 ---- */
    var slotWrap = el("div", ROOT + "-slot-wrap");
    slotWrap.appendChild(el("div", ROOT + "-slot-title", "日程时间段："));
    var slot = el("div", ROOT + "-slot" + (data.slotFree ? " free" : ""));
    slot.appendChild(
      el("span", ROOT + "-slot-text",
        (data.dateText || "") + "  " + (data.timeText || ""))
    );
    slot.appendChild(el("span", ROOT + "-slot-status", data.slotStatus || "均可参会"));
    slotWrap.appendChild(slot);
    body.appendChild(slotWrap);

    /* ---- 操作按钮 ---- */
    var actions = el("div", ROOT + "-actions");
    var btnView = el("button", ROOT + "-btn", data.buttons && data.buttons.viewBusy || "看忙闲改时间");
    var btnConsult = el("button", ROOT + "-btn", data.buttons && data.buttons.consultTime || "征询时间");
    var btnCreate = el("button", ROOT + "-btn " + ROOT + "-btn--primary",
      data.buttons && data.buttons.create || "创建日程");
    btnView.type = "button";
    btnConsult.type = "button";
    btnCreate.type = "button";
    actions.appendChild(btnView);
    actions.appendChild(btnConsult);
    actions.appendChild(btnCreate);
    body.appendChild(actions);

    /* ---- 底部反馈栏 ---- */
    var feedback = el("div", ROOT + "-feedback");
    var thumbUp = el("span", ROOT + "-feedback-item", "👍");
    var thumbDown = el("span", ROOT + "-feedback-item", "👎");
    var copy = el("span", ROOT + "-feedback-item", "⧉");
    feedback.appendChild(thumbUp);
    feedback.appendChild(thumbDown);
    feedback.appendChild(copy);

    root.appendChild(header);
    root.appendChild(body);
    root.appendChild(feedback);

    /* ============================================================
     * 交互绑定
     * ========================================================== */
    function emitCreate() {
      if (!onCreate) return;
      var payload = {
        title: data.title,
        organizer: data.organizer,
        memberCount: data.memberCount,
        location: data.location,
        meetingType: data.meetingType,
        dateText: data.dateText,
        timeText: data.timeText,
        slotStatus: data.slotStatus,
        source: "schedule-create-card@" + VERSION
      };
      onCreate(payload);
    }

    btnView.addEventListener("click", function () {
      if (onCreate) onCreate({ action: "viewBusy", source: "schedule-create-card@" + VERSION });
    });
    btnConsult.addEventListener("click", function () {
      if (onCreate) onCreate({ action: "consultTime", source: "schedule-create-card@" + VERSION });
    });
    btnCreate.addEventListener("click", emitCreate);

    memberRow.addEventListener("click", function () {
      if (onCreate) onCreate({ action: "members", source: "schedule-create-card@" + VERSION });
    });

    header.addEventListener("click", function () {
      header.classList.toggle(ROOT + "-expanded");
    });

    [thumbUp, thumbDown, copy].forEach(function (item) {
      item.addEventListener("click", function () {
        item.classList.toggle(ROOT + "-feedback-item" + " active");
      });
    });

    return root;
  }

  function makeRow(iconText, label, clickable, valueText) {
    var row = el("div", ROOT + "-row" + (clickable ? " " + ROOT + "-row-clickable" : ""));
    var icon = el("span", ROOT + "-row-icon", iconText);
    var labelNode = el("span", ROOT + "-row-label", label == null ? "" : String(label));
    row.appendChild(icon);
    row.appendChild(labelNode);
    if (valueText != null) {
      row.appendChild(el("span", ROOT + "-row-value", valueText));
    }
    row.appendChild(el("span", ROOT + "-row-arrow", "›"));
    return row;
  }

  /* ============================================================
   * 公开 API
   * ========================================================== */
  var ScheduleCreateCard = {
    version: VERSION,
    /**
     * 挂载卡片到目标容器
     * @param {string|Element} container 选择器或 DOM 元素
     * @param {object} options { data, onCreate }
     * @returns {Element} 卡片根元素
     */
    mount: function (container, options) {
      var target = typeof container === "string" ? $(container) : container;
      if (!target) throw new Error("ScheduleCreateCard: container not found");
      var card = createCard(options || {});
      target.appendChild(card);
      return card;
    }
  };

  // 兼容 CommonJS / AMD / 全局
  if (typeof module !== "undefined" && module.exports) {
    module.exports = ScheduleCreateCard;
  }
  if (typeof define === "function" && define.amd) {
    define([], function () { return ScheduleCreateCard; });
  }
  global.ScheduleCreateCard = ScheduleCreateCard;
})(typeof window !== "undefined" ? window : this);
