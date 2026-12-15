Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D927606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 10:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=66FFxz2o;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D6rYUk8q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4877E6086A;
	Tue, 15 Dec 2026 10:41:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OSW834-Q5tF0; Tue, 15 Dec 2026 10:41:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F5446087B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797331272;
	b=ad+fixGQ/UOBG3NSTgZ6G4R78cAiKcOl3g4Yr0oA1lMFnvE/GGcibbY1Ul8LzRCQrrol
	 N86b5LDbcudU6Ktod3nbd9rxxeIGRb6xSmHlPcCpEx908fkm64pNdumKho0epEAMwSsT+
	 eOdHlGmdk+EcvnEN19LJJt2lP7D1r2olAt+mUxE9nLAV4Xs6kJoHIJ8bg2qQDeN3lVTU1
	 FgHi+xD8EEnNRLHbgw3TdW5NVZdUZcrHWcfjuJ8zTBRWdjLqvdKkeg+ScBMgRm6ZvmEIG
	 m69A/MTA2IVsia/dcBRsVv4TMVF8Np+ZIZFjqzzDSbS/FYSYyqC3n6vr38/pzPFr1yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797331272;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=idfR6d3P1Xp+7DjDt4n/GNUTD71vwu1tkLR/xKC5EBI=;
	b=aBiVP0YsQ8GEA8KWGMo1i5nhPiPbuKhBqlOH/Um+LbCFf0So0Z/t9vieTAdvhSr9Uaof
	 7Ln6cijiVpSzpT6QXOhRapeW6kGOsF3TyTj5PLakHyHwkpb0gx2tm1kODYZLso5kryp2x
	 WY8EFFSipA+LPK8lylC3AwrG36CbeibWhE91gX6WeauqjDHbG7ARX6Th9CQeJSrc9zcOD
	 MtTUU9CPA4wYSETdoUyVkS0BKN+wZME0mL6xhTnH3Vb/c1msyhbLgzrXgYWVfO+Wk14Uk
	 trgqS7eBf4PkOsJR78dbWwNYVM0yPNeao/KqtkfQJK3wIAwmyLAjObbM5TDTV+3fY4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797331272;
	bh=idfR6d3P1Xp+7DjDt4n/GNUTD71vwu1tkLR/xKC5EBI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=66FFxz2oH3VeB0XGS7yKnxzO6o/X9F4Epeunf5V1/NnxR7goHiC8hSQAAMJUBVUYZ
	 qIfReGlzSFUJjG8pw7g+sKyr1LMSvWw+ihcIOUTn2Prck8rcuXLOlEJ4cO1drdwqAl
	 DS7JxOAnlk2VMcwtmJZQKAR3QHglOaiwCGi7+K6wcCxBL4yrGxYX36Q5FtD2/MrmAw
	 FWRD6wj3p9ka2W7AFIMQguoFsnSyeDR6UGMrZ06076Tjr0iHy26e39maoOgI1+vmUX
	 tPzRqlPVNsD0hDq1a8MGwiteXznHk4dwNNgg3wxTverdHizBmNBONDSGZRr76swaDI
	 czh9aew8cElsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F5446087B;
	Tue, 15 Dec 2026 10:41:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EC2525C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:41:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 437A340A8B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:41:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B22YB2TQCiCf for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 10:41:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1256240A6E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=192.198.163.6
X-Greylist: delayed 62 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 15 Dec 2026 10:41:08 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=D6rYUk8q
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1256240A6E
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797331269; x=1828867269;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=BJBQmcXghxaBcBwf4nUPjRpCLtSW+G0oebyth9ky/KU=;
 b=D6rYUk8qZSgJeaAmcB8lhUXcbBRptDMEFVK976PE9hHH6C8pvPZUovQZ
 AgOXsiSxH43ncTY8O56ff5Zc3Wrbn5BNZV5i26hVoqZWgVbhXJCwesDpi
 o3G/oRj32QC9ByQJnVyfrIctFWla6i64S2wRUq+lg0P07t/WBPQ9J7/ep
 5+H5rRDtkvBpUH72To6HsU2u8FAwpkmrulaR6j55LYhopd4B1PNJiNl/H
 /H/q6C7fJs+0GTpMNt931WwqsMMpuMuFZvyjamM7Q8brzNg1/IGWjO/h0
 d87dyZOo3227+i62Hcf0XsP2Iusno6OTW+hmt4XBT8ithDD6lbaxN9bV5 w==;
X-CSE-ConnectionGUID: B4ti9BWNT8mNgUCop0MH9g==
X-CSE-MsgGUID: +9J+CHncT6CEglo198ZaeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="139795"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="139795"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:40:03 -0800
X-CSE-ConnectionGUID: KHHGTQ41T1qFCjiogFaSFA==
X-CSE-MsgGUID: gyur13x3TraJcbESkESzpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17181361"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 02:40:02 -0800
From: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com,
 Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH iwl-next v4] ixgbe: E610: force phy link to get down when
 interface is down
Date: Tue, 15 Dec 2026 11:17:57 +0100
Message-Id: <20261215101757.952347-1-jedrzej.jagielski@intel.com>
X-Mailer: git-send-email 2.31.1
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the E610 family, similarly to the E8xx adapters, the default behavior
is for the PHY link to remain up even when the corresponding OS interface
is down.

Add function setting down the PHY config IXGBE_ACI_PHY_ENA_LINK bit
what leads to disabling PHY link. Make setting IXGBE_ACI_PHY_ENA_LINK
by other function dependent on link-down-on-close state which is disabled
by default and able to be toggled only for E610 devices.

Now ixgbe_close() needs to share some of the ixgbe_watchdog_link_is_down
code so move the common part into the separate function.

Align functionality with the implementation of the ice driver.

Let user to configure link-down-on-close enablement through ethtool.
As WoL and link-down-on-close are 2 contradictory features ensure
they both cannot be enabled at same time.

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
---
v2: apply Paul's notes
v3: use e_err
v4: mutual exclusion with wol; do not reconf on link toggling
---
 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  1 +
 drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c | 93 ++++++++++++++++++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h |  3 +
 .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c  | 30 ++++++
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 37 ++++++--
 5 files changed, 151 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe.h b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
index f3dfeae5b1e8..344c7de4187b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
@@ -682,6 +682,7 @@ struct ixgbe_adapter {
 #define IXGBE_FLAG2_MOD_POWER_UNSUPPORTED	BIT(22)
 #define IXGBE_FLAG2_API_MISMATCH		BIT(23)
 #define IXGBE_FLAG2_FW_ROLLBACK			BIT(24)
+#define IXGBE_FLAG2_LINK_DOWN_ON_CLOSE		BIT(25)
 
 	/* Tx fast path data */
 	int num_tx_queues;
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
index 4edb22ac24fd..eba8abaca877 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
@@ -1818,6 +1818,73 @@ void ixgbe_fc_autoneg_e610(struct ixgbe_hw *hw)
 	hw->fc.current_mode = hw->fc.requested_mode;
 }
 
+bool ixgbe_is_phy_link_down(struct ixgbe_hw *hw)
+{
+	struct ixgbe_adapter *adapter = hw->back;
+
+	return (adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE) &&
+	       !netif_running(adapter->netdev);
+}
+
+/**
+ * ixgbe_disable_phy_link - force phy link to get down
+ * @hw: pointer to hardware structure
+ *
+ * Send 0x0601 with the IXGBE_ACI_PHY_ENA_LINK bit set down.
+ *
+ * Return: the exit code of the operation.
+ */
+int ixgbe_disable_phy_link(struct ixgbe_hw *hw)
+{
+	struct ixgbe_aci_cmd_get_phy_caps_data pcaps = {};
+	struct ixgbe_aci_cmd_set_phy_cfg_data pcfg = {};
+	int err;
+
+	err = ixgbe_aci_get_phy_caps(hw, false, IXGBE_ACI_REPORT_ACTIVE_CFG,
+				     &pcaps);
+	if (err)
+		return err;
+
+	ixgbe_copy_phy_caps_to_cfg(&pcaps, &pcfg);
+
+	pcfg.caps &= ~IXGBE_ACI_PHY_ENA_LINK;
+	pcfg.caps |= IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
+
+	return ixgbe_aci_set_phy_cfg(hw, &pcfg);
+}
+
+/**
+ * ixgbe_prepare_phy_link_for_wol - make sure the PHY link allows Wake-on-LAN
+ * @hw: pointer to hardware structure
+ *
+ * Return: 0 on success, -ENOLINK if link-down-on-close is enabled,
+ * other negative error code on failure.
+ */
+int ixgbe_prepare_phy_link_for_wol(struct ixgbe_hw *hw)
+{
+	struct ixgbe_aci_cmd_get_phy_caps_data pcaps = {};
+	struct ixgbe_aci_cmd_set_phy_cfg_data pcfg = {};
+	struct ixgbe_adapter *adapter = hw->back;
+	int err;
+
+	if (adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE)
+		return -ENOLINK;
+
+	err = ixgbe_aci_get_phy_caps(hw, false, IXGBE_ACI_REPORT_ACTIVE_CFG,
+				     &pcaps);
+	if (err)
+		return err;
+
+	if (pcaps.caps & IXGBE_ACI_PHY_ENA_LINK)
+		return 0;
+
+	ixgbe_copy_phy_caps_to_cfg(&pcaps, &pcfg);
+
+	pcfg.caps |= IXGBE_ACI_PHY_ENA_LINK | IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
+
+	return ixgbe_aci_set_phy_cfg(hw, &pcfg);
+}
+
 /**
  * ixgbe_disable_rx_e610 - Disable RX unit
  * @hw: pointer to hardware structure
@@ -2024,8 +2091,11 @@ int ixgbe_setup_eee_e610(struct ixgbe_hw *hw, bool enable_eee)
 		return err;
 
 	ixgbe_copy_phy_caps_to_cfg(&phy_caps, &phy_cfg);
-	phy_cfg.caps |= (IXGBE_ACI_PHY_ENA_LINK |
-			IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT);
+	if (ixgbe_is_phy_link_down(hw))
+		phy_cfg.caps &= ~IXGBE_ACI_PHY_ENA_LINK;
+	else
+		phy_cfg.caps |= IXGBE_ACI_PHY_ENA_LINK;
+	phy_cfg.caps |= IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
 
 	if (enable_eee) {
 		if (hw->phy.eee_speeds_advertised & IXGBE_LINK_SPEED_2_5GB_FULL)
@@ -2102,6 +2172,7 @@ int ixgbe_setup_phy_link_e610(struct ixgbe_hw *hw)
 	u8 rmode = IXGBE_ACI_REPORT_TOPO_CAP_MEDIA;
 	u64 sup_phy_type_low, sup_phy_type_high;
 	u64 phy_type_low = 0, phy_type_high = 0;
+	bool force_on_required;
 	int err;
 
 	err = ixgbe_aci_get_link_info(hw, NULL);
@@ -2167,6 +2238,12 @@ int ixgbe_setup_phy_link_e610(struct ixgbe_hw *hw)
 		phy_type_high |= IXGBE_PHY_TYPE_HIGH_10G_USXGMII;
 	}
 
+	/* If IXGBE_ACI_PHY_ENA_LINK has been explicitly disabled that means
+	 * we need to force PHY link UP state during PHY link setup
+	 */
+	force_on_required = !ixgbe_is_phy_link_down(hw) &&
+			    !(pcfg.caps & IXGBE_ACI_PHY_ENA_LINK);
+
 	/* Mask the set values to avoid requesting unsupported link types. */
 	phy_type_low &= sup_phy_type_low;
 	pcfg.phy_type_low = cpu_to_le64(phy_type_low);
@@ -2175,8 +2252,11 @@ int ixgbe_setup_phy_link_e610(struct ixgbe_hw *hw)
 
 	if (pcfg.phy_type_high != pcaps.phy_type_high ||
 	    pcfg.phy_type_low != pcaps.phy_type_low ||
-	    pcfg.caps != pcaps.caps) {
-		pcfg.caps |= IXGBE_ACI_PHY_ENA_LINK;
+	    pcfg.caps != pcaps.caps || force_on_required) {
+		if (ixgbe_is_phy_link_down(hw))
+			pcfg.caps &= ~IXGBE_ACI_PHY_ENA_LINK;
+		else
+			pcfg.caps |= IXGBE_ACI_PHY_ENA_LINK;
 		pcfg.caps |= IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
 
 		err = ixgbe_aci_set_phy_cfg(hw, &pcfg);
@@ -2221,7 +2301,10 @@ int ixgbe_set_phy_power_e610(struct ixgbe_hw *hw, bool on)
 	if (phy_caps.caps == phy_cfg.caps)
 		return 0;
 
-	phy_cfg.caps |= IXGBE_ACI_PHY_ENA_LINK;
+	if (ixgbe_is_phy_link_down(hw))
+		phy_cfg.caps &= ~IXGBE_ACI_PHY_ENA_LINK;
+	else
+		phy_cfg.caps |= IXGBE_ACI_PHY_ENA_LINK;
 	phy_cfg.caps |= IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
 
 	return ixgbe_aci_set_phy_cfg(hw, &phy_cfg);
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h
index 4fb4ab99d458..8aad7608be3f 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h
@@ -48,6 +48,9 @@ int ixgbe_cfg_phy_fc(struct ixgbe_hw *hw,
 		     enum ixgbe_fc_mode req_mode);
 int ixgbe_setup_fc_e610(struct ixgbe_hw *hw);
 void ixgbe_fc_autoneg_e610(struct ixgbe_hw *hw);
+bool ixgbe_is_phy_link_down(struct ixgbe_hw *hw);
+int ixgbe_disable_phy_link(struct ixgbe_hw *hw);
+int ixgbe_prepare_phy_link_for_wol(struct ixgbe_hw *hw);
 void ixgbe_disable_rx_e610(struct ixgbe_hw *hw);
 int ixgbe_init_phy_ops_e610(struct ixgbe_hw *hw);
 int ixgbe_identify_phy_e610(struct ixgbe_hw *hw);
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index 5197b07ab9b6..ccc049178010 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -139,6 +139,8 @@ static const char ixgbe_priv_flags_strings[][ETH_GSTRING_LEN] = {
 	"vf-ipsec",
 #define IXGBE_PRIV_FLAGS_AUTO_DISABLE_VF	BIT(2)
 	"mdd-disable-vf",
+#define IXGBE_PRIV_LINK_DOWN_ON_CLOSE	BIT(3)
+	"link-down-on-close",
 };
 
 #define IXGBE_PRIV_FLAGS_STR_LEN ARRAY_SIZE(ixgbe_priv_flags_strings)
@@ -2460,6 +2462,18 @@ static int ixgbe_set_wol_acpi(struct net_device *netdev,
 static int ixgbe_set_wol_e610(struct net_device *netdev,
 			      struct ethtool_wolinfo *wol)
 {
+	struct ixgbe_adapter *adapter = ixgbe_from_netdev(netdev);
+
+	if (wol->wolopts) {
+		int err = ixgbe_prepare_phy_link_for_wol(&adapter->hw);
+
+		if (err) {
+			if (err == -ENOLINK)
+				e_info(drv, "Cannot enable Wake-on-LAN while link-down-on-close is enabled\n");
+			return err;
+		}
+	}
+
 	if (wol->wolopts & (WAKE_UCAST | WAKE_MCAST | WAKE_BCAST))
 		return ixgbe_set_wol_acpi(netdev, wol);
 	else
@@ -3823,6 +3837,9 @@ static u32 ixgbe_get_priv_flags(struct net_device *netdev)
 	if (adapter->flags2 & IXGBE_FLAG2_AUTO_DISABLE_VF)
 		priv_flags |= IXGBE_PRIV_FLAGS_AUTO_DISABLE_VF;
 
+	if (adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE)
+		priv_flags |= IXGBE_PRIV_LINK_DOWN_ON_CLOSE;
+
 	return priv_flags;
 }
 
@@ -3840,6 +3857,19 @@ static int ixgbe_set_priv_flags(struct net_device *netdev, u32 priv_flags)
 	if (priv_flags & IXGBE_PRIV_FLAGS_VF_IPSEC_EN)
 		flags2 |= IXGBE_FLAG2_VF_IPSEC_ENABLED;
 
+	flags2 &= ~IXGBE_FLAG2_LINK_DOWN_ON_CLOSE;
+	if (priv_flags & IXGBE_PRIV_LINK_DOWN_ON_CLOSE) {
+		if (adapter->hw.mac.type != ixgbe_mac_e610) {
+			e_info(probe, "Cannot set private flags: Feature supported only for E610 devices\n");
+			return -EOPNOTSUPP;
+		}
+		if (adapter->wol) {
+			e_info(probe, "Cannot enable link-down-on-close while Wake-on-LAN is enabled\n");
+			return -EBUSY;
+		}
+		flags2 |= IXGBE_FLAG2_LINK_DOWN_ON_CLOSE;
+	}
+
 	flags2 &= ~IXGBE_FLAG2_AUTO_DISABLE_VF;
 	if (priv_flags & IXGBE_PRIV_FLAGS_AUTO_DISABLE_VF) {
 		if (adapter->hw.mac.type == ixgbe_mac_82599EB) {
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index d44e0f909c3b..6c49e693c454 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -7487,6 +7487,9 @@ int ixgbe_open(struct net_device *netdev)
 	ixgbe_free_all_tx_resources(adapter);
 err_setup_tx:
 	ixgbe_reset(adapter);
+	/* ixgbe_reset() may have re-enabled the link */
+	if ((adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE))
+		ixgbe_disable_phy_link(hw);
 
 	return err;
 }
@@ -7510,6 +7513,20 @@ static void ixgbe_close_suspend(struct ixgbe_adapter *adapter)
 	ixgbe_free_all_rx_resources(adapter);
 }
 
+static void ixgbe_handle_link_down(struct ixgbe_adapter *adapter)
+{
+	struct net_device *netdev = adapter->netdev;
+
+	if (test_bit(__IXGBE_PTP_RUNNING, &adapter->state))
+		ixgbe_ptp_start_cyclecounter(adapter);
+
+	e_info(drv, "NIC Link is Down\n");
+	netif_carrier_off(netdev);
+
+	/* ping all the active vfs to let them know link has changed */
+	ixgbe_ping_all_vfs(adapter);
+}
+
 /**
  * ixgbe_close - Disables a network interface
  * @netdev: network interface device structure
@@ -7532,6 +7549,17 @@ int ixgbe_close(struct net_device *netdev)
 
 	ixgbe_fdir_filter_exit(adapter);
 
+	/* internal close/open cycles keep netif_running() true */
+	if (ixgbe_is_phy_link_down(&adapter->hw)) {
+		int err;
+
+		err = ixgbe_disable_phy_link(&adapter->hw);
+		if (err)
+			e_err(drv, "Cannot set PHY link down\n");
+
+		ixgbe_handle_link_down(adapter);
+	}
+
 	ixgbe_release_hw_control(adapter);
 
 	return 0;
@@ -8207,14 +8235,7 @@ static void ixgbe_watchdog_link_is_down(struct ixgbe_adapter *adapter)
 	if (ixgbe_is_sfp(hw) && hw->mac.type == ixgbe_mac_82598EB)
 		adapter->flags2 |= IXGBE_FLAG2_SEARCH_FOR_SFP;
 
-	if (test_bit(__IXGBE_PTP_RUNNING, &adapter->state))
-		ixgbe_ptp_start_cyclecounter(adapter);
-
-	e_info(drv, "NIC Link is Down\n");
-	netif_carrier_off(netdev);
-
-	/* ping all the active vfs to let them know link has changed */
-	ixgbe_ping_all_vfs(adapter);
+	ixgbe_handle_link_down(adapter);
 }
 
 static bool ixgbe_ring_tx_pending(struct ixgbe_adapter *adapter)

base-commit: 39708c618097b5cb252d9c28785d49ad100e683d
-- 
2.31.1

