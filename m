Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035C6606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 07:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5jetqdfp;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MYJMOOFn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D018E41002;
	Fri, 18 Dec 2026 07:22:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AtoXIIGaCSUQ; Fri, 18 Dec 2026 07:22:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C43741026
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797578535;
	b=PwAywnmXblDTOpGePvoaOVJivHqX+iKv2ftYQu+fNiPp+YVq8sahLFvMCd1v2ONY6niC
	 3YG1Crfe+ix7icSpgePQv91myD9ODwfvniJmiUef5QuZP4TV6Gw8IOOLijECEo4qxmn63
	 t7IFnmBtKdELqiDAqVMfAx5pWca+hQbJEIT2CLLLx51MFGQfnvhyE81otW8MUsLgqweF9
	 OwJv1S9IB/ghlcqjnqDkYPAbNk6FygBIHTSNortBIeGY5uocS/ahVkHC2UeJ+d8/8VSFa
	 rptzbdNPJo2LVKBFwhP7IhgVbfXVOWl0py2fH+UlEJu2Ukj0EIiw/jzj9fynVxt5+/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797578535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yR13oA3YVQtWdDomYl0oTT568rhVUesqZeX16W8Z9fM=;
	b=GOi7d0JjXyWKRxGdiHUgpLOf0mfgcUgsER8+0juJ1OiG3qPug5GL/1Ea8rSqdxZ0jKOG
	 0b/8PpD8NsN6X4adtgSNMrNOlPTdqnWLYpgBa3TE2NcwFXKJzm6ekizEC7YkAL9L8QwFP
	 OAQucpCtBFD6YGi6fdudxzr+BEGB/dpYHDZubSuKuYO3BTEHrZ6DatQitcXe1MvunZFtY
	 4PDVXh49buVBwEHUYWB46cmsaDQm+ninxVcb8FiuPxigvnwuteAW9Jo8dBxUhUWiEaPEG
	 k7Mt2k9dnLnZrwzQpKyFJ4rOPfXMU0jEWJs0jVXNeWaovhdJwDwCQpz/9frXoV2B1lA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MYJMOOFn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797578535;
	bh=yR13oA3YVQtWdDomYl0oTT568rhVUesqZeX16W8Z9fM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5jetqdfp6fcOlffhwewLehbURICz+Jx+JAb2/PXP9YcF/qYeAnVTlYnvuzZroXwSv
	 wWzYcn/f501fwl+rLECdYXDgoeM8riZ/H1Zo6JGpQLDc4A6QnwExipCAI3kY8ZDm66
	 IxnlBPjBQrZ1X6yBbfvPobv1ElBdjJeXmjjILwyDtxFaW52WF/bd0uVgpmRsHqfYRQ
	 7CKzYKU/cfsi/ufXzIhcRKC4O3S2IJItEgwiYFrU6o3vKzWFa/D1mIkdNKjAyQvGD9
	 EPilo4aI0HZB0b9VlCuhpP7cEzZCuOCoH6vqgo8sBU3sAeplcs6gv69qqqqRjjW9DM
	 W/SYqohMa//nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C43741026;
	Fri, 18 Dec 2026 07:22:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA761111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 07:22:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CC60640C55
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 07:22:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uEd5mC4i41ml for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 07:22:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 02CDB41002
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=192.198.163.4
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.4;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=MYJMOOFn
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 02CDB41002
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 07:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797578533; x=1829114533;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ir1rbUIo7CJQHo+XxyH3vgcTgPdnTt3WQ03CQ4Pu89s=;
 b=MYJMOOFnkkf1+FOXXOycKcjjiaXUI6zv7QX7Eq+4iel+6/W140TH3mXT
 b7aJUAvUZmN+QUj+1CPdEMf95PBU+Ie1aYuzaUznyaikQM1BqnGEa+qxn
 Tjb3mhCOtZcpYMJA7Hx6c78n/FpBO+T0obfD20JCUNPMfeVGxNRqzRYQ4
 ljcePNyRkE7xtCHX52CdkMQI1lGbsoHcgy0dfhqvJ8QSx8j0nr2UzuS2G
 iIFKYfdB0SlgAXLnSmMA0JSQGz7U3FSrc7CXEVAHWkRKvTkEiNCaeCHiN
 2p9MMB7V7EcGLsaUEvzKgd8eOyZ3wHa6OymSuLhHc0HSd53+i/lOJnyGy Q==;
X-CSE-ConnectionGUID: COqO51N1SqGf51V//rwNKA==
X-CSE-MsgGUID: HdhIXAv4TTmM1sZSHyR4yA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1488856"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1488856"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 23:22:13 -0800
X-CSE-ConnectionGUID: 4pnUSWVcRga3WJeYuzb+3g==
X-CSE-MsgGUID: cqSHSmgVR+ivu3JgwB+eqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19621663"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa011.fm.intel.com with ESMTP; 17 Dec 2026 23:22:12 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Cc: Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Tomasz Lichwala <tomasz.lichwala@linux.intel.com>
Subject: [PATCH iwl-next v5 1/2] ice: parse external Root of Trust capability
Date: Fri, 18 Dec 2026 08:22:08 +0100
Message-ID: <20261218072209.2995-2-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261218072209.2995-1-aleksandr.loktionov@intel.com>
References: <20261218072209.2995-1-aleksandr.loktionov@intel.com>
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

Reserve the external PQC Root of Trust capability ID in the shared libie
capability list and parse its value into the device capabilities.

Firmware reports 1 when an external Root of Trust (eRoT) controller is
present and 0 when it is not. Keep a separate bit for an explicit value
other than 0 or 1, so the flash path can reject an unknown answer
instead of reading it as absence: an image the eRoT turns down leaves an
erased flash bank behind, so guessing is worse than not flashing. Set
both bits with |=, so a duplicated capability entry cannot undo a verdict
already taken from an earlier one: an invalid value always rejects the
update, and a mix of 0 and 1 keeps the eRoT checks enabled.

Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Reviewed-by: Tomasz Lichwala <tomasz.lichwala@linux.intel.com>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_common.c | 7 +++++++
 drivers/net/ethernet/intel/ice/ice_type.h   | 3 +++
 include/linux/net/intel/libie/adminq.h      | 1 +
 3 files changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index daea083..43d9379 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -2480,6 +2480,13 @@ ice_parse_common_caps(struct ice_hw *hw, struct ice_hw_common_caps *caps,
 	case LIBIE_AQC_CAPS_TX_SCHED_TOPO_COMP_MODE:
 		caps->tx_sched_topo_comp_mode_en = (number == 1);
 		break;
+	case LIBIE_AQC_CAPS_EXTERNAL_PQC_ROT_PRESENT:
+		/* sticky, so a duplicated entry cannot clear an earlier verdict */
+		caps->external_pqc_rot_present |= (number == 1);
+		caps->external_pqc_rot_invalid |= (number != 0 && number != 1);
+		ice_debug(hw, ICE_DBG_INIT, "%s: external_pqc_rot = %u\n",
+			  prefix, number);
+		break;
 	default:
 		/* Not one of the recognized common capabilities */
 		found = false;
diff --git a/drivers/net/ethernet/intel/ice/ice_type.h b/drivers/net/ethernet/intel/ice/ice_type.h
index 4b6ed42..1ff69f7 100644
--- a/drivers/net/ethernet/intel/ice/ice_type.h
+++ b/drivers/net/ethernet/intel/ice/ice_type.h
@@ -311,6 +311,9 @@ struct ice_hw_common_caps {
 	/* Post update reset restriction */
 	bool reset_restrict_support;
 	bool tx_sched_topo_comp_mode_en;
+	/* External Root of Trust (eRoT) controller present */
+	bool external_pqc_rot_present;
+	bool external_pqc_rot_invalid;
 };
 
 /* IEEE 1588 TIME_SYNC specific info */
diff --git a/include/linux/net/intel/libie/adminq.h b/include/linux/net/intel/libie/adminq.h
index 839114d..df42f5b 100644
--- a/include/linux/net/intel/libie/adminq.h
+++ b/include/linux/net/intel/libie/adminq.h
@@ -175,6 +175,7 @@ LIBIE_CHECK_STRUCT_LEN(16, libie_aqc_list_caps);
 #define LIBIE_AQC_CAPS_PENDING_OROM_VER			0x004B
 #define LIBIE_AQC_CAPS_NET_VER				0x004C
 #define LIBIE_AQC_CAPS_PENDING_NET_VER			0x004D
+#define LIBIE_AQC_CAPS_EXTERNAL_PQC_ROT_PRESENT		0x004E
 #define LIBIE_AQC_CAPS_RDMA				0x0051
 #define LIBIE_AQC_CAPS_LED				0x0061
 #define LIBIE_AQC_CAPS_SDP				0x0062
-- 
2.56.0

