Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B018D606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VVg4UwiV;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VobekTQB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86B0380F44;
	Tue,  8 Dec 2026 15:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H5kJEUgwlrkM; Tue,  8 Dec 2026 15:26:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DE3780E5E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796743600;
	b=ON4p4KGBKttRCpBVbZrpjaq+XZmukj8Zb+ScoggRxHSLJh/RxLI2hLcH7rGHAnQjEkFg
	 9fGueaeVGsas1E6V6q7BnzCv6aHuIXsSRADdiDQU2/4FoG5OQsDcqsVvsK0nk1FnfELVL
	 uGus5T0iRv+Ijtf+4LKw+HwZrBGtfhN7dzFHAXR8Ra2hczmGfZ4T2MyxTVwTAd8f4AFRk
	 IKhruW2uGoBLpup9NaoiNrnz6iHcCqpmyfqrnIGG3tLinmrridgiOVUXpi0v9NSTqbNaz
	 lCmPOcwsJ7TQnO9+OW5ZiJZ51lWQUyjI+ds0eoj5sgvnsj7A9jYjQAtarS6e4beGwHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nuibA8DrxMY6Xb1TdmGRXocgOu0QkZmzysXZBr7LULg=;
	b=mucmWIwNJHS06Ll6PAraKx/xvJSQzeEiBFpsvuxHodZKCln23L25aWTrHn5DQnyDdOAz
	 PKs2OCehJ4auOWE8rOnP1OgrK5NogaEoDpL/PgvaeveWJ8UWENfzmxOOhSmmEXnIZxEcH
	 ajOSVMl/R6tw7oQu2nnZBdUfIeXqy9MlWvEwguOIXjut0HHOgm0n/hZXdvzrryI+ZHITZ
	 9qbD4eAwU5qnWVgZ4a6WG2VBBwcAiTQc2Bi4kX9sG9uYt9ffBt7rDcnYEo96CfZuMKu/T
	 zDxPcXp8iPTeS7F+8vKNNOzmOADS/YFDLXwmN6680TJWoT3DJ01oM+PAYlZVq0PwFaw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796743600;
	bh=nuibA8DrxMY6Xb1TdmGRXocgOu0QkZmzysXZBr7LULg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VVg4UwiVy44MykNgFsBZbwSVkWN4Myo7mfnaaRUxhcsqXJo5SLPUit6DCdZlTjQoe
	 vVNV48d/+cfIYsjR8b0afHVb2qyeO6XlGtaJiuzLNhANInnRjkYDhJyZ5YJ8A+0kOL
	 IxCOOwEtqaEU6GI5bzY99/PPIuBRlvfhmeSUX/YO/c0RtvHDgECl8he3MiN2fdd2Ox
	 rAC8S/MPkTuKd99e8G/Faa/ImPXlsxLBZhGz0zI3uFnoVQR3TzRqc22a+2Ky2WiHuE
	 4JMlJ6vAMr3aklQ+ZkBb4Z8DULRZU/AqJ7afoCpmc95J2hSvzmBNiLRyfHuzGZYjS0
	 4+mYF+AGVFDfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DE3780E5E;
	Tue,  8 Dec 2026 15:26:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A15C109A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:26:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7A85D606E6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HWWQQr6x-5Ln for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:26:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5BE6F606D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.6
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 08 Dec 2026 15:26:38 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=VobekTQB
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=milena.olech@intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5BE6F606D4
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796743598; x=1828279598;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Kj6rVqIyWpEQgNal4olb+HPuRUwTg5ZL68nH3wuH9GA=;
 b=VobekTQBCCtS7cB4i9pvbebzdvYoN3tKIi+KU3NS/pB2Ui6WaL62WZmq
 GUJMCYV4SGvs0rslwJf3QHO8rcNfI4rfw2yUFEpjvwBIGDxpnNtm11Loc
 ZoMkZhdfYsojxnnBq4/tN9qiCZNtfHblR2ZNs7wGPPsPCzip5dijh+L3J
 PrpWDS9kbUf5Vla2/2sAl9MOZJD9d9q1yFTw0MzPZI6xRaYmFsQaDJ5h6
 GmpfO3DMPSO/y8zkLDikcy1nz9wBkXmwPjOMeHQnOaYm7YXfRqhKp0Nem
 Kvy5TZ8YuZjiRmVqZ7bR+GBgxH6re58yuJw9g6VtFq1+oObB5k+pMMP/S g==;
X-CSE-ConnectionGUID: ST7WZQAfRNe6G2IU/0Q2YQ==
X-CSE-MsgGUID: R0xO0PDFS+GlctxiD9Umrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="64998"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="64998"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 07:25:34 -0800
X-CSE-ConnectionGUID: o/PEi4RgQp+153UvG9/X5g==
X-CSE-MsgGUID: 434t8/W5QaGkEAi7b/r86Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15294617"
Received: from gklab-003-013.igk.intel.com ([10.91.173.45])
 by fmviesa002.fm.intel.com with ESMTP; 08 Dec 2026 07:05:26 -0800
From: Milena Olech <milena.olech@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Milena Olech <milena.olech@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH iwl-net] ice: skip PHY port command preparation on E830
Date: Tue,  8 Dec 2026 16:05:41 +0100
Message-ID: <20261208150553.89449-1-milena.olech@intel.com>
X-Mailer: git-send-email 2.52.0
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_ptp_tmr_cmd() prepares the ports with ice_ptp_port_cmd() before it
triggers the sync command. On E830 this ends in ice_ptp_port_cmd_e830(),
which writes E830_ETH_GLTSYN_CMD to the PHY with a sideband queue message.

E830 synchronizes the PHY timers with the source timer automatically, so
no such preparation is needed. When the sideband write fails, the failure
is returned from ice_ptp_tmr_cmd(). ptp4l reports "failed to step clock:
Input/output error", and dmesg shows "PTP failed to adjust time, err -5".

Return 0 for E830 without writing to the PHY, and remove the now unused
ice_ptp_port_cmd_e830().

Fixes: f00307522786 ("ice: Implement PTP support for E830 devices")
Co-developed-by: Jacob Keller <jacob.e.keller@intel.com>
Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
Signed-off-by: Milena Olech <milena.olech@intel.com>
Reviewed-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c | 23 +++++----------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
index de389c354b75..55ed7f36f839 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
@@ -5262,23 +5262,6 @@ static void ice_ptp_write_direct_phc_time_e830(const struct ice_hw *hw,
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
@@ -5531,6 +5514,9 @@ int ice_ptp_one_port_cmd(struct ice_hw *hw, u8 configured_port,
  * some families this can be done in one shot, but for other families each
  * port must be configured individually.
  *
+ * This is a no-op for E830, which relies solely on the source MAC timer
+ * commands, without a separate port command register in the PHY.
+ *
  * Return:
  * * %0     - success
  * * %other - failed to write port command
@@ -5544,7 +5530,8 @@ static int ice_ptp_port_cmd(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd)
 	case ICE_MAC_E810:
 		return ice_ptp_port_cmd_e810(hw, cmd);
 	case ICE_MAC_E830:
-		return ice_ptp_port_cmd_e830(hw, cmd);
+		/* E830 sync PHYs automatically with no need for prep */
+		return 0;
 	default:
 		break;
 	}

base-commit: 7f35ed0baf9e0723858340d4fb74dc92e0ef0cae
-- 
2.52.0

