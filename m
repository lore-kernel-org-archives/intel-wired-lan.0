Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EDE606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 09:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FZ1vSsa3;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ljC1lym1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC67C40D54;
	Fri, 18 Dec 2026 09:51:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7HxBTE6vwr49; Fri, 18 Dec 2026 09:51:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2827240E22
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587482;
	b=tQWHa+UXzYD7IeLvIaCV4OvSrpAzOum/U5cEgEsRYSV0YSyjveDQ/GEv11WuRAU3MWUt
	 iKOxwwovWFEhLnBcnepS5jihOOJ7kjoRJV4pHKTkFYBnfD1HZ5GbYeiekHi5mrS9mwsxR
	 8/ooBTTZeQZcFz9jKZ/ywHVwVz2ANHM0i2dUU3jo9BONRQRM8jqKL80iYKqAbSYfzd4Hs
	 fJKMw8W5Yr62kWmnwYOigSJyL0mQVyYoGu02LKlgnWJQwKVH/vvyFXbl7B1B8IPPX3wsB
	 ZMYkRzdU6W3vqvHc5cTSzhf6VyWMbcfcJ4FI/qPkEFOzUBh03Gv0ivilUfST6LFuZSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587482;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=d2TCWsprvAijolmmpuM2D98xd6Feu4vJtSfhIOuXJl8=;
	b=m1XwRNj7yqUbWebvnQUbruXNX59IdaBgOMZsw76M23AY4gztZJtZHIwdf4UQZV5J/Vym
	 9NxhLmemC8Eznohw/a6102C3Qy6AJGps6fKs2FjSDPEzqeakaiNIjerxxCas44JT9LUaF
	 36vy4xsm1Vgt+5MFWz8U/hwSC6v8NPA/Rm54OMRenArnkbm17a1CWo39+BCUm6uk5RCI4
	 A73ksydk5IMpAuhcWvdq1HSC5Lb6JTuRav7PDjUGBWQkbhKcKdwY3eDQU3jGdAdjWlImp
	 tUJE0OQSTtMI4E+gsoGWqoxp5e/gpMlzrz1Abd95AD6m2bblde9jNSjOmlrJfK+CkhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797587482;
	bh=d2TCWsprvAijolmmpuM2D98xd6Feu4vJtSfhIOuXJl8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FZ1vSsa3AwG3dNvfcdE2Crv9e2XOzIyoUz7EC7PbVXZtIrYsr7VH5TUTFQCJBlXPE
	 A93J9IPQHte/+gL0VRJDyJaiwQYVid1gsc3nkqaPv5lnhgqHXRwahb6DkLNC4qIz8A
	 oioYtHGHmVpbCejrbHq1ytP7r+gUDVYvPcwhEfClDQwO5OD/D19qsJEITtwJ5SFhON
	 xdOan3FPpLu3bb6JTGeAkIDC7wXRw1CiUNk+2EOTH2Odh6/8VcuhF7od8u+O0JlmFB
	 KkN94SWXY/lF4F8taJZCsZb/zH/3DV5e6rbeTP3mwArsrRBw7TFNP9C2qZXUTg4HgE
	 mVqLgfU2cACjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2827240E22;
	Fri, 18 Dec 2026 09:51:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6A81F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:51:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A7EA581EA5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:51:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zQ-uQkMVSUjk for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 09:51:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D03B781339
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=grzegorz.nitka@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=ljC1lym1
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D03B781339
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797587480; x=1829123480;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=d2TCWsprvAijolmmpuM2D98xd6Feu4vJtSfhIOuXJl8=;
 b=ljC1lym1uCV4eOuwr/FBIht79Ui5WtCnuj83ch+RckbdSylQgsJyjjDZ
 +IUrUb4VFVGRW3zGAf8B4dvV3RC4mZcJvf10Ain2mO1rmRk/WQQTtHpjz
 T4izY9abcrc+IJRq+JCTxXk/tXvrIDOpUFASjHspDYjcBLPV0lBnRoBQ5
 xF+QlyZGVZJEEBf0gdZQr0N2KnKCEzp8AV+f4Cjv7WPmPTc2ZStErfqh7
 OmOAew9kRT6KyQivl7ol//DQiNyHBoDGl9F+32mTcCcb09QBPHe4xDdUr
 3Cy+F+dKwajR6mnG3RAE15b3hjuE/hRIqwv1c8Hz05iw2cys43gbtgPtC w==;
X-CSE-ConnectionGUID: KETP8990SVCMYGk7McDtsQ==
X-CSE-MsgGUID: f+ETxb3xTaugIQ8Jopwx6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6782566"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6782566"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:51:19 -0800
X-CSE-ConnectionGUID: OQ0+h6UmSp6wbqei4Z5q2w==
X-CSE-MsgGUID: 2mruMQlBRwe/dhMvhcFjEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19923487"
Received: from gklab-003-001.igk.intel.com ([10.91.173.48])
 by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 01:51:16 -0800
From: Grzegorz Nitka <grzegorz.nitka@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Milena Olech <milena.olech@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH v2 iwl-net] ice: skip PHY port command preparation on E830
Date: Fri, 18 Dec 2026 10:42:33 +0100
Message-Id: <20261218094233.2596952-1-grzegorz.nitka@intel.com>
X-Mailer: git-send-email 2.39.3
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Milena Olech <milena.olech@intel.com>

ice_ptp_tmr_cmd() prepares the ports with ice_ptp_port_cmd() before it
triggers the sync command. On E830 this ends in ice_ptp_port_cmd_e830(),
which writes E830_ETH_GLTSYN_CMD to the PHY with a sideband queue message.

E830 synchronizes the PHY timers with the source timer automatically, so
no such preparation is needed. When the sideband write fails, the failure
is returned from ice_ptp_tmr_cmd(). ptp4l reports "failed to step clock:
Input/output error", and dmesg shows "PTP failed to adjust time, err -5".

Return 0 for E830 without writing to the PHY. Remove the now unused
ice_ptp_port_cmd_e830() and E830_ETH_GLTSYN_CMD, along with the unreachable
E830 case in ice_ptp_tmr_cmd_to_port_reg().

Fixes: f00307522786 ("ice: Implement PTP support for E830 devices")
Co-developed-by: Jacob Keller <jacob.e.keller@intel.com>
Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
Signed-off-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
Signed-off-by: Milena Olech <milena.olech@intel.com>
Reviewed-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
v2: removed unused E830_ETH_GLTSYN_CMD defitnion and removed
    ICE_MAC_E830 path from ice_ptp_tmr_cmd_to_port_reg() (sashiko findings)
---
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c | 24 +++++----------------
 drivers/net/ethernet/intel/ice/ice_ptp_hw.h |  3 ---
 2 files changed, 5 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
index 1d56b332c666..8a18809b76cf 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
@@ -287,7 +287,6 @@ static u32 ice_ptp_tmr_cmd_to_port_reg(struct ice_hw *hw,
 	 */
 	switch (hw->mac_type) {
 	case ICE_MAC_E810:
-	case ICE_MAC_E830:
 		return ice_ptp_tmr_cmd_to_src_reg(hw, cmd) & TS_CMD_MASK_E810;
 	default:
 		break;
@@ -5206,23 +5205,6 @@ static void ice_ptp_write_direct_phc_time_e830(const struct ice_hw *hw,
 	wr32(hw, GLTSYN_TIME_H(tmr_idx), upper_32_bits(time));
 }
 
-/**
- * ice_ptp_port_cmd_e830 - Prepare all external PHYs for a timer command
- * @hw: pointer to HW struct
- * @cmd: Command to be sent to the port
- *
- * Prepare the external PHYs connected to this device for a timer sync
- * command.
- *
- * Return: 0 on success, negative error code when PHY write failed
- */
-static int ice_ptp_port_cmd_e830(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd)
-{
-	u32 val = ice_ptp_tmr_cmd_to_port_reg(hw, cmd);
-
-	return ice_write_phy_reg_e810(hw, E830_ETH_GLTSYN_CMD, val);
-}
-
 /**
  * ice_read_phy_tstamp_e830 - Read a PHY timestamp out of the external PHY
  * @hw: pointer to the HW struct
@@ -5395,6 +5377,9 @@ int ice_ptp_one_port_cmd(struct ice_hw *hw, u8 configured_port,
  * some families this can be done in one shot, but for other families each
  * port must be configured individually.
  *
+ * This is a no-op for E830, which relies solely on the source MAC timer
+ * commands, without a separate port command register in the PHY.
+ *
  * Return:
  * * %0     - success
  * * %other - failed to write port command
@@ -5408,7 +5393,8 @@ static int ice_ptp_port_cmd(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd)
 	case ICE_MAC_E810:
 		return ice_ptp_port_cmd_e810(hw, cmd);
 	case ICE_MAC_E830:
-		return ice_ptp_port_cmd_e830(hw, cmd);
+		/* E830 sync PHYs automatically with no need for prep */
+		return 0;
 	default:
 		break;
 	}
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.h b/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
index ba71bb4a3ab8..73d70fbdf6aa 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
@@ -611,9 +611,6 @@ static inline u64 ice_get_base_incval(struct ice_hw *hw)
 /* E810 timer command register */
 #define E810_ETH_GLTSYN_CMD		0x03000344
 
-/* E830 timer command register */
-#define E830_ETH_GLTSYN_CMD		0x00088814
-
 /* E810 PHC time register */
 #define E830_GLTSYN_TIME_L(_tmr_idx)	(0x0008A000 + 0x1000 * (_tmr_idx))
 

base-commit: e3edcdce0fa25b53b8a8a21a6348093f45cf3ead
-- 
2.39.3

