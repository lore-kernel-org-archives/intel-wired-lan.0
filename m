Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88328606A695
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 14:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=u8i3Uc16;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lscQ212Y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5137C80DE7;
	Mon, 30 Nov 2026 14:41:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vmb7bGcYrAMD; Mon, 30 Nov 2026 14:41:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EB6AB80DAF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796049702;
	b=T/W/xkjSVfy93iG7b1mOBLcmiIPbvEGAchYXRFpbaqXUsJrwkIBQn7LZ+i3GmdAxDobL
	 EMNfVrrcie0JDryFg7yEDwCzPj/k3V06FhKox53M3yGcexC6Dp1E4g/8I1RNYOgTmoFjQ
	 Gl58RA2IZPAs99pmKQ4sFHzrUwGnik3Qj3YiRJtJIFMdfplZNwVbeSHMC1ScFWxnhQQur
	 64lM9j8MlZpCQ+9m9g9PSRoQGRgmrs6gqnGS/B2192lyDTiZUBFaUKC6//+mF8AI7b6IR
	 STBuxSNE8bumuXEIkM87sHseFDhNVTB9xvmXGuyWC3FFkfeVtaxJtbdTKc4AjQvIRcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796049702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cO+hBIplMLQmM9O4ETlE65OTbZ4iXQosxM6oRosT8iI=;
	b=pyIWIK5dciBrHtQICY5638Gdn8U3blugV/QcuSgPQIb5ZEPNqJ/JBeu5rWjAMPEyLaJB
	 ZztUgCoIxN2EbILDYCQqOaz2UEju/lSPGuqrdgiLXrLZP60VkNBoqZRs4PhjCCsuzR6wJ
	 QwP8ok2CasoKrNr79/iYgxeBDBkdG3CXStT88UsDgKWqy9kxBjqg0vdNWH6xy4W+mdNKb
	 LMz7P5Ndl+R7kLMNSr5hx5oUjo61csM6e30WllPHlIvKEWRhCChB26yw32oRVH5BYfElV
	 Dg5ra3g2LN6DSFR6zQYx/2A+WoUBe4JPXjK9tDEuMxOsq7GBsrWN7hgFc45IN/VkXIQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796049702;
	bh=cO+hBIplMLQmM9O4ETlE65OTbZ4iXQosxM6oRosT8iI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=u8i3Uc16Dv+08wlMNmqQpj+BJvjuRwmNDS8fs4M3497jKOXMb3PBZ5Tf9KNyPG03F
	 zCVrPai5PkUIinoZJyqXjZvLqsSDlqjFU62LfBYHBQLkJGtaxjyJBqluCUMvcPNNcv
	 hlS2lEIImJcbcfMXPZLBKVJd+3IlB3E8hK3fQzfdtVW/tfktBxgDJZn/Qmw8d49iMA
	 IPyYfbrOoOLzUjnMZmD9WWUyVWH6DhwculeyupAHfkUfFzT/64T965BM7y2oAExRF4
	 OgfRW7ybxYVVIhu10KDsV90YFGE74Cg9Vf6Y0CREwR9wS13vJd9F2lYBAq3oBmb5Gb
	 vTgT7FttbQirw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB6AB80DAF;
	Mon, 30 Nov 2026 14:41:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DFCEF49D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 14:41:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D1E4360745
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 14:41:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EGkVZELS1tGm for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 14:41:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E4C0606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.21;
 helo=mgamail.intel.com; envelope-from=tomasz.lichwala@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=lscQ212Y
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0E4C0606A6
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 14:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796049699; x=1827585699;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=cO+hBIplMLQmM9O4ETlE65OTbZ4iXQosxM6oRosT8iI=;
 b=lscQ212Y1CEda3c4oPaiCE0k021UgJjStk2eiAsODckJ8L68AQfpGhdQ
 Dkt25rLBZbdU1M5ad6HgYXE1y/n8x4zRQDZKZl3s1vkSwGWUtWfQLtblu
 lPCHGGbTmNnBGT/TTy9SNbmbD2kVj/Jj87RH0A14S3MoVQnvqS3yongR7
 KRg/x5hfnEIDeXlxeniihTLbnmVsP1IJEELvyojM6noHUsvNc6pyNLSAy
 h58YLcjg4gkbHdFBBfp6MGUmN6PX+CL6vRpafwTmiGdPkGliZyzhaOKwF
 h8OTRMO8SDDC58iLoF6a5Rum/Dt+rsQxkZLSE6ibkraOZQ2Rxo7yV0UCe Q==;
X-CSE-ConnectionGUID: VT8tlH1hTTewP8omTTFt0g==
X-CSE-MsgGUID: Z2Pt7qfiS9ukmLeWMu/XNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4978532"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4978532"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:41:37 -0800
X-CSE-ConnectionGUID: D/ApWhxoSFCyf1200bg3hg==
X-CSE-MsgGUID: bgKkuCAxRrO5WQ/PqXGSKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12982419"
Received: from os-delivery.igk.intel.com ([10.123.220.8])
 by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 06:41:36 -0800
From: Tomasz Lichwala <tomasz.lichwala@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com,
 Tomasz Lichwala <tomasz.lichwala@linux.intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [iwl-next v2] ixgbe: implement Total Port Shutdown for E610
Date: Mon, 30 Nov 2026 15:41:35 +0100
Message-ID: <20261130144135.3556475-1-tomasz.lichwala@linux.intel.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement Total Port Shutdown (TPS) for E610. When TPS is provisioned
in the NVM (by the platform firmware), the driver disables the PHY link
when the interface is brought down and at the end of probe if the
interface is not running.

When the PORT_DIS bit is set in the Link Default Override TLV in
the NVM PFA area, enable Total Port Shutdown (TPS). This forces the
link-down-on-close private flag and prevents the user from changing
it via ethtool, ensuring the PHY is powered down when the interface
is brought down as provisioned in the NVM.

The Link Default Override TLV (0x134) is read from the NVM PFA during
driver init. Each port has its own 10-word configuration block within
the TLV. If the PORT_DIS bit is set in the port's link_options field,
the driver sets both TOTAL_PORT_SHUTDOWN_ENA and LINK_DOWN_ON_CLOSE
flags.

TPS takes precedence over Wake-on-LAN and manageability: the link is
disabled on close even if WoL is enabled, matching the existing
link-down-on-close behaviour and ice.

Changing link settings or EEE via ethtool while the interface is down
may still re-enable the link until the next close, as before this patch.

Signed-off-by: Tomasz Lichwala <tomasz.lichwala@linux.intel.com>
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
v2:
- index the Link Default Override TLV by hw->bus.func instead of
  PCI_FUNC() and call set_lan_id() before the lookup in ixgbe_sw_init()
- read only the link options word and drop struct
  ixgbe_link_default_override_tlv, keeping the 10-word per-port stride
- return -ERANGE when the per-port block does not fit in the 16-bit NVM
  word offset
- harden ixgbe_get_pfa_module_tlv() against u16 overflow, as ice does
- disable the PHY link at the end of probe on TPS ports that are not
  running; setup_eee() enables the link unconditionally, so a
  never-opened port would otherwise keep its link up

v1: https://patchwork.ozlabs.org/project/intel-wired-lan/patch/20260810075652.27915-1-tomasz.lichwala@linux.intel.com/

 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  1 +
 drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c | 52 +++++++++++++++++--
 drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h |  1 +
 .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c  | 13 +++++
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 24 ++++++++-
 .../ethernet/intel/ixgbe/ixgbe_type_e610.h    |  7 +++
 6 files changed, 93 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe.h b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
index 344c7de4187b..bac3b85a1d63 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
@@ -683,6 +683,7 @@ struct ixgbe_adapter {
 #define IXGBE_FLAG2_API_MISMATCH		BIT(23)
 #define IXGBE_FLAG2_FW_ROLLBACK			BIT(24)
 #define IXGBE_FLAG2_LINK_DOWN_ON_CLOSE		BIT(25)
+#define IXGBE_FLAG2_TOTAL_PORT_SHUTDOWN_ENA	BIT(26)
 
 	/* Tx fast path data */
 	int num_tx_queues;
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
index b4a3f255ec8f..d649b523f71b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
@@ -3903,7 +3903,8 @@ int ixgbe_reset_hw_e610(struct ixgbe_hw *hw)
 static int ixgbe_get_pfa_module_tlv(struct ixgbe_hw *hw, u16 *module_tlv,
 				    u16 *module_tlv_len, u16 module_type)
 {
-	u16 pfa_len, pfa_ptr, pfa_end_ptr;
+	struct ixgbe_adapter *adapter = hw->back;
+	u16 pfa_len, pfa_ptr, max_tlv;
 	u16 next_tlv;
 	int err;
 
@@ -3915,12 +3916,18 @@ static int ixgbe_get_pfa_module_tlv(struct ixgbe_hw *hw, u16 *module_tlv,
 	if (err)
 		return err;
 
+	/* PFA length covers the length word, all TLVs and one trailing word */
+	if (check_add_overflow(pfa_ptr, pfa_len - 1, &max_tlv)) {
+		e_dev_warn("PFA at 0x%04x with length 0x%04x overflows 16-bit word space\n",
+			   pfa_ptr, pfa_len);
+		return -EINVAL;
+	}
+
 	/* Starting with first TLV after PFA length, iterate through the list
 	 * of TLVs to find the requested one.
 	 */
 	next_tlv = pfa_ptr + 1;
-	pfa_end_ptr = pfa_ptr + pfa_len;
-	while (next_tlv < pfa_end_ptr) {
+	while (next_tlv < max_tlv) {
 		u16 tlv_sub_module_type, tlv_len;
 
 		/* Read TLV type */
@@ -3945,12 +3952,49 @@ static int ixgbe_get_pfa_module_tlv(struct ixgbe_hw *hw, u16 *module_tlv,
 		/* Check next TLV, i.e. current TLV pointer + length + 2 words
 		 * (for current TLV's type and length).
 		 */
-		next_tlv = next_tlv + tlv_len + 2;
+		if (check_add_overflow(next_tlv, 2, &next_tlv) ||
+		    check_add_overflow(next_tlv, tlv_len, &next_tlv)) {
+			e_dev_warn("TLV type 0x%04x length 0x%04x overflows 16-bit word space\n",
+				   tlv_sub_module_type, tlv_len);
+			return -EINVAL;
+		}
 	}
 	/* Module does not exist */
 	return -ENODATA;
 }
 
+/**
+ * ixgbe_get_link_default_override - Get link default override from NVM
+ * @hw: pointer to hardware structure
+ * @link_options: pointer to the port's link options word to populate
+ *
+ * Read the link options word of this port's block in the Link Default
+ * Override TLV from the NVM PFA.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int ixgbe_get_link_default_override(struct ixgbe_hw *hw, u16 *link_options)
+{
+	u32 blk_start, blk_end;
+	u16 tlv, tlv_len;
+	int err;
+
+	err = ixgbe_get_pfa_module_tlv(hw, &tlv, &tlv_len,
+				       IXGBE_E610_SR_LINK_DEFAULT_OVERRIDE_PTR);
+	if (err)
+		return err;
+
+	blk_start = tlv + IXGBE_E610_SR_PFA_TLV_HDR_SIZE +
+		    hw->bus.func * IXGBE_E610_SR_PFA_LINK_OVERRIDE_WORDS;
+	blk_end = blk_start + IXGBE_E610_SR_PFA_LINK_OVERRIDE_WORDS;
+
+	if (blk_end > tlv + IXGBE_E610_SR_PFA_TLV_HDR_SIZE + tlv_len ||
+	    blk_end - 1 > U16_MAX)
+		return -ERANGE;
+
+	return ixgbe_read_ee_aci_e610(hw, blk_start, link_options);
+}
+
 /**
  * ixgbe_read_pba_string_e610 - Read PBA string from NVM
  * @hw: pointer to hardware structure
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h
index 1f4c8b022698..009b34a7434b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h
@@ -82,6 +82,7 @@ int ixgbe_read_ee_aci_e610(struct ixgbe_hw *hw, u16 offset, u16 *data);
 int ixgbe_read_ee_aci_buffer_e610(struct ixgbe_hw *hw, u16 offset,
 				  u16 words, u16 *data);
 int ixgbe_validate_eeprom_checksum_e610(struct ixgbe_hw *hw, u16 *checksum_val);
+int ixgbe_get_link_default_override(struct ixgbe_hw *hw, u16 *link_options);
 int ixgbe_reset_hw_e610(struct ixgbe_hw *hw);
 int ixgbe_get_flash_data(struct ixgbe_hw *hw);
 int ixgbe_aci_nvm_update_empr(struct ixgbe_hw *hw);
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index dfe12f1ce77b..27c3e71842da 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -3860,6 +3860,19 @@ static int ixgbe_set_priv_flags(struct net_device *netdev, u32 priv_flags)
 		}
 	}
 
+	/* Do not allow any change to link-down-on-close when Total Port
+	 * Shutdown is enabled - the flag is managed by TPS exclusively.
+	 */
+	if (adapter->flags2 & IXGBE_FLAG2_TOTAL_PORT_SHUTDOWN_ENA) {
+		bool cur = !!(adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE);
+		bool req = !!(priv_flags & IXGBE_PRIV_LINK_DOWN_ON_CLOSE);
+
+		if (req != cur) {
+			e_warn(probe, "Setting link-down-on-close not supported on this port\n");
+			return -EOPNOTSUPP;
+		}
+	}
+
 	flags2 &= ~IXGBE_FLAG2_LINK_DOWN_ON_CLOSE;
 	if (priv_flags & IXGBE_PRIV_LINK_DOWN_ON_CLOSE) {
 		if (adapter->hw.mac.type == ixgbe_mac_e610) {
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index a6a6883a8021..ac08d6bd7e97 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -6989,9 +6989,23 @@ static int ixgbe_sw_init(struct ixgbe_adapter *adapter,
 	if (hw->mac.ops.init_swfw_sync)
 		hw->mac.ops.init_swfw_sync(hw);
 
-	if (hw->mac.type == ixgbe_mac_e610)
+	if (hw->mac.type == ixgbe_mac_e610) {
+		u16 link_options;
+		int err;
+
 		mutex_init(&hw->aci.lock);
 
+		/* bus.func selects the TLV block; it is set only later */
+		hw->mac.ops.set_lan_id(hw);
+		err = ixgbe_get_link_default_override(hw, &link_options);
+		if (!err && (link_options & IXGBE_LINK_OVERRIDE_PORT_DIS)) {
+			adapter->flags2 |=
+				IXGBE_FLAG2_TOTAL_PORT_SHUTDOWN_ENA |
+				IXGBE_FLAG2_LINK_DOWN_ON_CLOSE;
+			e_dev_info("Total Port Shutdown enabled\n");
+		}
+	}
+
 #ifdef IXGBE_FCOE
 	/* FCoE support exists, always init the FCoE lock */
 	spin_lock_init(&adapter->fcoe.lock);
@@ -12070,6 +12084,14 @@ static int ixgbe_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		hw->mac.ops.setup_eee(hw, eee_enable);
 	}
 
+	if (adapter->flags2 & IXGBE_FLAG2_TOTAL_PORT_SHUTDOWN_ENA) {
+		/* netdev is already registered, so ndo_open may have run */
+		rtnl_lock();
+		if (!netif_running(netdev) && ixgbe_disable_phy_link(hw))
+			e_dev_err("Cannot set PHY link down\n");
+		rtnl_unlock();
+	}
+
 	ixgbe_devlink_init_regions(adapter);
 	devl_register(adapter->devlink);
 	devl_unlock(adapter->devlink);
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_type_e610.h b/drivers/net/ethernet/intel/ixgbe/ixgbe_type_e610.h
index 959cacecae49..7e36fd3647aa 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_type_e610.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_type_e610.h
@@ -29,6 +29,13 @@
 #define IXGBE_E610_SR_NETLIST_BANK_PTR		0x46
 #define IXGBE_E610_SR_NETLIST_BANK_SIZE		0x47
 
+/* Link Default Override TLV in PFA */
+#define IXGBE_E610_SR_LINK_DEFAULT_OVERRIDE_PTR	0x134
+#define IXGBE_E610_SR_PFA_LINK_OVERRIDE_WORDS	10
+#define IXGBE_E610_SR_PFA_TLV_HDR_SIZE		2
+
+#define IXGBE_LINK_OVERRIDE_PORT_DIS		BIT(2)
+
 /* The OROM version topology */
 #define IXGBE_OROM_VER_PATCH_MASK		GENMASK_ULL(7, 0)
 #define IXGBE_OROM_VER_BUILD_MASK		GENMASK_ULL(23, 8)
-- 
2.54.0

