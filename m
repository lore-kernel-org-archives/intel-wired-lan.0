Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E55606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 16:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PkRQyupl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K4ufwlUN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5B5860732;
	Tue, 29 Dec 2026 16:08:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wNnNOVFNmuND; Tue, 29 Dec 2026 16:08:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BA05060663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798560495;
	b=AQtdKeUSiBoP2KE6InqwFRWwYTRKEaAO6Y0SGPEtOsfvRuW0twv02ZnMm1ULsZZI9M/0
	 TPx2Dv27O7Sls/cvZd0RXb/xQkZ/f1ioZTeXQLK+6jX8ATPPDfyNW7XTQDJSpcTlmtJWl
	 9CqhLZwTAk5qqXA5/KxT0/2pMc0hivOd0ARUyIkwAVLMIAUsJid+URFc3rYkTHcBflOMi
	 GWTvAF7MRbVWgmL9FXKlKb3f0WWdX6fGgBSLL0N8LOE24rawAWjAiTA1ORG30Dsi4bmdA
	 Y0w0NZh6mP0DPPSSWsGmUi4wA2e7VkeX1g+3BXVSQcwEvtTexqkWeZtYA5GIOVk2dgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798560495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zs/3N6vpnXQQafjcdpgHfdONkquoYgUVb0V/fo2FTzo=;
	b=XTxJcP8y4xuczfvndWtKfbFUA63jr6n7H7Z7+HSJHehUS9dFK8Qg+5KHoQ9leL2PbWHy
	 +fESszn6DZ84VeO31SWKrE7zU7hAGRpA694ShH+n6P6k4yOYFwE/HSfNXP0dEuOp2E4xC
	 yuIpXY5G/hR7Cpflg1Zc2RAEcJ/5udipc7WV+9iU3Hr3Si0nexIj11BBgltZdIGDPXO9V
	 LITb6by/hPgh9H7zTD8riOfanKEZkzCMDjgE04rDgMuE0bEHpiIGURSA7Kf7EBfqNa98V
	 bp7zKJFAK5QMqzjCDY071GPTkTEz4fNSNB2OdQmskkQqi2HysOLQF5kbTVRpVtG6LFg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K4ufwlUN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798560495;
	bh=zs/3N6vpnXQQafjcdpgHfdONkquoYgUVb0V/fo2FTzo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PkRQyupl+E251Iynz5SCvIsnJLjZyaXU7uIOcKgRgkMRIYxLQiVHrfRupTrikExL1
	 Bk+y7fvJmHC7yb9MuPBeqo5qxI1xA7QE6CrU46xwKJ7emofsTatShX9c5gciNJfG77
	 6YIs7+cz9BsSrqvbO2p9obfQNZe+f9ANmc7DjMGLhiZfHkC8PYyU2VvyjspiWjDd/2
	 9QUKiiiHpq2u4g4ofqpJ8JszIRYhDuG5+wYlIaRx3poswiOEweWN24AzkVRrX9AUJn
	 +NT7RQJN6DhUfJZSAl5Ix4VfrzV2KwgYshUR2uwexMxogev+Jl8Y33MbX820/ipI8V
	 bj87WYK9NCZYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA05060663;
	Tue, 29 Dec 2026 16:08:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 35ACF2A8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 16:08:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1B35160663
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 16:08:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 33pfruuYyAV3 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 16:08:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5040E605D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=K4ufwlUN
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5040E605D1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 16:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798560492; x=1830096492;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=zs/3N6vpnXQQafjcdpgHfdONkquoYgUVb0V/fo2FTzo=;
 b=K4ufwlUNRlZq969GxKbtLn5dAiLzi0OnbUUh9lQZOerD8SMgAC0E7pHu
 Kw5NwTZe260bDBXyklnV1bU2k1O7smy4ekkIF7daH0Ipbv7XGGhr/jZlm
 71n5tN8tFDFEb6V6KzKgbwrHmfPav8bFFs4RLbt69zJ0+jYUf2clWlCC+
 E+gFyDuRGVPmqpIKe1m56f5RQpQwrcDnasnxXuIWzMBePBjqRy9QVERu9
 DwTkf4Ra59gRKTlCfbegUcCltKHpiBDtte+ohLh9z7y94ZL3mcresOIYp
 KSapGVB/j4aHyICcaRA6Cijitl9a9faXYZiD5FnfPT7ifjAlEDesIQBEg g==;
X-CSE-ConnectionGUID: HwKze2EnTDWtg74fLiCJtw==
X-CSE-MsgGUID: EzKMoGPVRFmRQGpegq5iBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7531674"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7531674"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:08:10 -0800
X-CSE-ConnectionGUID: HG6/unEwSBe+ZwJEQ/QlaQ==
X-CSE-MsgGUID: GC7ikgwJTemXB6PfkzabKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="18294660"
Received: from ccdlinuxdev13.iil.intel.com ([143.185.161.17])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:08:08 -0800
From: Dima Ruinskiy <dima.ruinskiy@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Michael Serajnik <dev@mser.at>, Andy Staples <andy.staples@live.com>
Subject: [PATCH iwl-next] igc: enable 100Mbps link in D3 if partner is not
 10Mbps-capable
Date: Tue, 29 Dec 2026 18:07:57 +0200
Message-Id: <20261229160757.1146914-1-dima.ruinskiy@intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

By default, I225/I226 disables all speeds but 10 Mbps when in D3, to
minimize power consumption. However, some modern switches dropped support
for 10 Mbps. With these switches, link is not established in D3, leading
to Wake-on-LAN failures.

Query PHY 10 Mbps support of the device and the link partner during the
suspend flow. Clear the "disable 100M in D3" bit if 10 Mbps is not
supported on the link. With this approach, the link always converges
to the lowest speed supported by the partner.

Reported-by: Michael Serajnik <dev@mser.at>
Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-20261012/057767.html
Suggested-by: Andy Staples <andy.staples@live.com>
Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-20261221/060219.html
Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
---
 drivers/net/ethernet/intel/igc/igc_defines.h |  5 +++
 drivers/net/ethernet/intel/igc/igc_main.c    | 29 ++++++++++++++--
 drivers/net/ethernet/intel/igc/igc_phy.c     | 36 ++++++++++++++++++++
 drivers/net/ethernet/intel/igc/igc_phy.h     |  1 +
 4 files changed, 68 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_defines.h b/drivers/net/ethernet/intel/igc/igc_defines.h
index 369aaccbd24e..480892807e9b 100644
--- a/drivers/net/ethernet/intel/igc/igc_defines.h
+++ b/drivers/net/ethernet/intel/igc/igc_defines.h
@@ -742,4 +742,9 @@
 #define IGC_LTRMAXV_LSNP_REQ		0x00008000 /* LTR Snoop Requirement */
 #define IGC_LTRMAXV_SCALE_SHIFT		10
 
+/* PHY power management defines */
+#define IGC_I225_PHPM_DIS_1000_D3	BIT(3)
+#define IGC_I225_PHPM_DIS_100_D3	BIT(9)
+#define IGC_I225_PHPM_DIS_2500_D3	BIT(12)
+
 #endif /* _IGC_DEFINES_H_ */
diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index e36d6761a0be..eb796c3bd521 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -7534,6 +7534,22 @@ static void igc_remove(struct pci_dev *pdev)
 	pci_disable_device(pdev);
 }
 
+static void igc_configure_low_power_link_up(struct igc_hw *hw,
+					    bool disable_100m)
+{
+	u32 phpm;
+
+	phpm = rd32(IGC_I225_PHPM);
+	phpm |= IGC_I225_PHPM_DIS_1000_D3 | IGC_I225_PHPM_DIS_2500_D3;
+
+	if (disable_100m)
+		phpm |= IGC_I225_PHPM_DIS_100_D3;
+	else
+		phpm &= ~IGC_I225_PHPM_DIS_100_D3;
+
+	wr32(IGC_I225_PHPM, phpm);
+}
+
 static int __igc_shutdown(struct pci_dev *pdev, bool *enable_wake,
 			  bool runtime)
 {
@@ -7542,7 +7558,12 @@ static int __igc_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	u32 wufc = runtime ? IGC_WUFC_LNKC : adapter->wol;
 	struct igc_hw *hw = &adapter->hw;
 	u32 ctrl, rctl, status;
-	bool wake;
+	bool wake, supports_10m;
+
+	/* Check if both ends of the link support 10 Mbps mode.
+	 * Needs to be done before possible PHY reset in __igc_close().
+	 */
+	supports_10m = igc_phy_supports_10mbps(hw);
 
 	rtnl_lock();
 	netif_device_detach(netdev);
@@ -7585,10 +7606,12 @@ static int __igc_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	}
 
 	wake = wufc || adapter->en_mng_pt;
-	if (!wake)
+	if (!wake) {
 		igc_power_down_phy_copper_base(&adapter->hw);
-	else
+	} else {
 		igc_power_up_link(adapter);
+		igc_configure_low_power_link_up(hw, supports_10m);
+	}
 
 	if (enable_wake)
 		*enable_wake = wake;
diff --git a/drivers/net/ethernet/intel/igc/igc_phy.c b/drivers/net/ethernet/intel/igc/igc_phy.c
index b758a7e0f013..ed1796594790 100644
--- a/drivers/net/ethernet/intel/igc/igc_phy.c
+++ b/drivers/net/ethernet/intel/igc/igc_phy.c
@@ -99,6 +99,42 @@ s32 igc_phy_has_link(struct igc_hw *hw, u32 iterations,
 	return ret_val;
 }
 
+/**
+ * igc_phy_supports_10mbps - Check for a common advertised 10 Mbps mode
+ * @hw: pointer to the HW structure
+ *
+ * Return: true if both ends advertise a common 10 Mbps mode, false if
+ * they do not, or if it cannot be determined, e.g., due to autoneg not
+ * being complete, or any register read failure.
+ */
+bool igc_phy_supports_10mbps(struct igc_hw *hw)
+{
+	u16 status, aneg_adv, lp_ability;
+	s32 ret_val;
+
+	ret_val = hw->phy.ops.read_reg(hw, PHY_STATUS, &status);
+	if (ret_val)
+		return false;
+
+	ret_val = hw->phy.ops.read_reg(hw, PHY_STATUS, &status);
+	if (ret_val)
+		return false;
+
+	if (!(status & MII_SR_AUTONEG_COMPLETE))
+		return false;
+
+	ret_val = hw->phy.ops.read_reg(hw, PHY_AUTONEG_ADV, &aneg_adv);
+	if (ret_val)
+		return false;
+
+	ret_val = hw->phy.ops.read_reg(hw, PHY_LP_ABILITY, &lp_ability);
+	if (ret_val)
+		return false;
+
+	return !!((aneg_adv & lp_ability) &
+		 (NWAY_AR_10T_HD_CAPS | NWAY_AR_10T_FD_CAPS));
+}
+
 /**
  * igc_power_up_phy_copper - Restore copper link in case of PHY power down
  * @hw: pointer to the HW structure
diff --git a/drivers/net/ethernet/intel/igc/igc_phy.h b/drivers/net/ethernet/intel/igc/igc_phy.h
index d37a89174826..9124ba6c66d4 100644
--- a/drivers/net/ethernet/intel/igc/igc_phy.h
+++ b/drivers/net/ethernet/intel/igc/igc_phy.h
@@ -11,6 +11,7 @@ s32 igc_phy_hw_reset(struct igc_hw *hw);
 s32 igc_get_phy_id(struct igc_hw *hw);
 s32 igc_phy_has_link(struct igc_hw *hw, u32 iterations,
 		     u32 usec_interval, bool *success);
+bool igc_phy_supports_10mbps(struct igc_hw *hw);
 void igc_check_downshift(struct igc_hw *hw);
 s32 igc_setup_copper_link(struct igc_hw *hw);
 void igc_power_up_phy_copper(struct igc_hw *hw);
-- 
2.44.0

