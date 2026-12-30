Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F973606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 09:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9iV2NAuc;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n8vIgK2H
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A6C4606BF;
	Wed, 30 Dec 2026 09:45:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E50D79E9ejAR; Wed, 30 Dec 2026 09:45:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 87B76606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798623920;
	b=FwJ5Vvnizobppisk2oDZrLuCAMrnkU8Jts4p4zhc6B+YTl23sVQlFtv66D7AZ5Y0viL0
	 boIRZS31/T2Od6tf5gp5ZFWpjLa5L0xPmmhmvbq0o0MexxBl6Z5nIHTo2tS67lV+VvXGy
	 h0i0aIC9ERSXR9XOGqY/p52hjY+0sxlEn9cpq0VuFZsmX2vuqNhdPCEBT5HIwT1sfpNS3
	 1jtu8V+97HAP9aTaa4EF1LUA2kHRKfAZQlJwXn2eOS0h1NI+gVte9XGp4CmKd293M3pfj
	 8zp6/TGRQNp1blSdjx/JbIkRn9n0P5INQRGn3n3EZTN1c+Gq/aJXB1RxObMmQrNZO8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798623920;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gQeL5QXYGSklz5IWKhj3Crh3xfEU4LkU6ETAKaPcWHU=;
	b=lOf1G/ZOdHA8lChjf6PXALfh69RjcSvmb2+ZXckPbOeb579lYhCZbwxpXt8wywjXOWOG
	 HHIxoAOtcuoT+ZW+8upiZFXIeaZEYZ+VlzVTo7Dn62L23nUTCeFqk4Tjdj+opGz/j76jo
	 ZY7zOUGD+n/23WdAVf2oufh79G1NeXy496O4FT2NxMAwaLytZ/K0cfCE4znefXyskrZcN
	 X2Rm6gO97cguf/b8QIHHl6lo1aju3xzkMD3PY1bqWXQY0p8jjVTY4xv0fsZLRzrefunf2
	 Y5fY2eZrWyB5gEDuxgHEhAZlVgAdPL6qLS1fxyb5uVxThnu/Fqr/TQiBxds28G6Z4Pg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798623920;
	bh=gQeL5QXYGSklz5IWKhj3Crh3xfEU4LkU6ETAKaPcWHU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=9iV2NAucZ0a0fzA35Ss9zCCohg6mCeStrUNX9RFsy2gzV5fxHtIz5VUumYIPuycbN
	 w88U3Lx6VxkGpRH7skbaP06l6gBMtCdLmT1u8i53REhKgelUNl/Oe8fuffkwf2K0ts
	 IRO+zwCA/vXMJgZbfJXPZEWgwFJCjjEy7riscgFKwHyGe58i2HvG6IGAjyVqLDnRNY
	 +hFDOZoziNFcKZAf3yeESZruYZvIGK9jXY+ub4NJbRH/nSaaWkRLpfievUSGyBC+ls
	 28MY1odT8Z0QYrbY11ZrfwP9lQhF78s8yDd7xwQLgNCUcugRDH1IbIsIXC7mFtIh5H
	 oeMRBO56kP/lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87B76606A3;
	Wed, 30 Dec 2026 09:45:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B27C13F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 09:45:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 98C3E80881
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 09:45:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Xt_O9ezhqll for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 09:45:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3E24B8083D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=sandeep.penigalapati@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=n8vIgK2H
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3E24B8083D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 09:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798623919; x=1830159919;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=gQeL5QXYGSklz5IWKhj3Crh3xfEU4LkU6ETAKaPcWHU=;
 b=n8vIgK2HvHFsbeUUeIlc/Fq8uC437c+2D0++VJmxS9uFxB08TjpgYuoC
 LkH/5PD43tOiW1/C3k/kU8j0qJHNwt3lFu+gN2R/McTTNBWv0UrqQzRbp
 oXHJvitFt0DwG1RdLQ6DiEEAzMsKft6TzD2CSTzhymbzWR0x1xoYRK8/b
 spyVOHbCzyTI807sGm67LQPIKnBF7aFO+oVVplTnO6UWnBBqH3VGbS7Cr
 5Q3DNksD/jqT51ACbbWKIZ4sLMNs63et0R+RYH3/O5S95Od69lYWLYxHJ
 0/CKFFJyXtPOtv8eZSqELpYb6QLMxZrvFVUJnp+kjboaPKWMlRjbBxbHg g==;
X-CSE-ConnectionGUID: fzqlvKzgT+m+ZLOFoimtWA==
X-CSE-MsgGUID: +5dXcXJyStmtg+4Rh9/7cA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7465481"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7465481"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:45:17 -0800
X-CSE-ConnectionGUID: H2cv0M5bQEWdiIqqM7Ds3w==
X-CSE-MsgGUID: sBT0aZZuR/SIJSXZeZAKUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21358293"
Received: from unknown (HELO intel.com) ([10.49.105.59])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:45:15 -0800
From: sandeep.penigalapati@intel.com
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 Sandeep Penigalapati <sandeep.penigalapati@intel.com>
Subject: [PATCH iwl-next] ice: add PPPoE to the default RSS hash configuration
Date: Wed, 30 Dec 2026 09:45:01 +0000
Message-Id: <20261230094501.17919-1-sandeep.penigalapati@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sandeep Penigalapati <sandeep.penigalapati@intel.com>

The ice PF driver programs a fixed set of RSS hash profiles at probe
time through default_rss_cfgs[], but PPPoE is not one of them. As a
result PPPoE-encapsulated traffic (EtherType 0x8864) is hashed to a
single Rx queue and does not spread across the queue set, which limits
multi-core scaling for PPPoE/BRAS style access workloads.

All of the required building blocks are already present in the driver
(the PPPoE segment header, the PPPoE session-id field extraction,
ICE_PROT_PPPOE and the PPPoE ptype bitmaps); only the default
configuration entries were missing.

Add seven PPPoE hash configurations: PPPoE session id, PPPoE/IPv4,
PPPoE/IPv4/UDP, PPPoE/IPv4/TCP, PPPoE/IPv6, PPPoE/IPv6/UDP and
PPPoE/IPv6/TCP.

Signed-off-by: Sandeep Penigalapati <sandeep.penigalapati@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_lib.c | 27 ++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index 2bdaca9f5..def226bb5 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -1774,6 +1774,33 @@ static const struct ice_rss_hash_cfg default_rss_cfgs[] = {
 	/* configure RSS for IPSEC ESP SPI with input set MAC_IPV4_SPI */
 	{ICE_FLOW_SEG_HDR_ESP,
 		ICE_FLOW_HASH_ESP_SPI, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE with input set PPPoE Session ID */
+	{ICE_FLOW_SEG_HDR_PPPOE,
+		ICE_FLOW_HASH_PPPOE_SESS_ID, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv4 with input set IPv4 src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_IPV4 |
+		ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_FLOW_HASH_IPV4, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv4/UDP with input set IPv4, UDP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_UDP |
+		ICE_FLOW_SEG_HDR_IPV4 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_UDP_IPV4, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv4/TCP with input set IPv4, TCP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_TCP |
+		ICE_FLOW_SEG_HDR_IPV4 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_TCP_IPV4, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv6 with input set IPv6 src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_IPV6 |
+		ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_FLOW_HASH_IPV6, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv6/UDP with input set IPv6, UDP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_UDP |
+		ICE_FLOW_SEG_HDR_IPV6 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_UDP_IPV6, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv6/TCP with input set IPv6, TCP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_TCP |
+		ICE_FLOW_SEG_HDR_IPV6 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_TCP_IPV6, ICE_RSS_OUTER_HEADERS, false},
 	/* configure RSS for gtpc6 with input set IPv6 src/dst */
 	{ICE_FLOW_SEG_HDR_GTPC | ICE_FLOW_SEG_HDR_IPV6,
 		ICE_FLOW_HASH_IPV6, ICE_RSS_OUTER_HEADERS, false},
-- 
2.34.1

