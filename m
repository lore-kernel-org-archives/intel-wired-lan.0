Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDD7606A333
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 17:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zW2xrFpo;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hhkHa66o
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8DD480A82;
	Mon, 30 Nov 2026 17:13:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXZks_SjcjrI; Mon, 30 Nov 2026 17:13:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 534E080889
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058836;
	b=DWTVAEc7kdE1L4SyWVJ0zDsIOHD7SaTNcj3yaqeVN5F1HTkp1oFi2UI1NNDDA5Bxk2HW
	 kxT4YZoJ24NJy1ZDCdjH0cNZTFWY7hsU59xIN8n1gEqWORn/kmHfWa119lmqqYooJ0CjX
	 ZCCEOIs/+AEjVCRqeZJ6eZOsjcaRp0sJX/ZCTvDJaEJRe/oDkLICkydeVMxXEHuE9uoj2
	 /WbmNLfEnXYhtjt45DrUoURsaIWxscOne2CAQW4Y6fG53yNWn9+zlrvmSWRgK3LEBC61V
	 wdDjobyP7OYrPJR0AlBGJdkLlR0wpKzzjZD8DOCvaWr3+rSelhjRFa9EU95ULl6U77A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
	b=MtWMl/ilvfECXywuLMw0uMNQMPrkGXmDfQ3vANO69DxTYcl1LspRw9KCVRmkIF8gQNvT
	 U/TptVcE9a+NjQaQYqByh0TSa8Dq9rHuyJuKhv7uMkX7U0zxR7RIFdSwWiKgy9jByruj7
	 9c4jtmsmToP4WcmXL62bei5UfJIB9v0oTUSM5CQCqj7kBvshjTs+NArAAn4PnZj6IfVLQ
	 4V8LZGCBGPL6AZqIDCBnGrFvv/GrkJnKcTy27jXjfkgs5sC5WypEJwavmz8MKPFn+2TMn
	 DLiSBv5vtj1i+8l+5nB4ESOk4cwj6gcl/N5lYlWpnn59hkPQvSqpjtgPlMEiDZ46IAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hhkHa66o;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796058836;
	bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zW2xrFpogod7MaVjx6IB94horq2YyyfqVr9tspdtWg+bjxEAfYO9ibDyAKnHIv4oM
	 46+H/xy5mstZOclb2DBE97FaGRez1RvVRFtuzbTlgL9+ii3CNEGWoJTkNyLPVgcANP
	 fEcJWnF9lUvn59N87Gk1LtEm3A9xNAGJjLDJTflVS0EMIzxPAG/QqUxa3Xlktf6S3G
	 QgVMmSJk9+8sVREoqi8O+gcB98rYwPj7Pz3ItOJNRPSMkGKu08GhK6p346TCufQk3Q
	 44O6o1FO8oPTPe0h7EGcm/wZ4XJ1/SmDb9u5asmWzMpahbg3Q4Bd3fnHTnwLfPbCDV
	 dFDDQmBF3jQRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 534E080889;
	Mon, 30 Nov 2026 17:13:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 77E0FD1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E25180893
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3meTL55NoPkz for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 17:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3A6880889
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=hhkHa66o
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C3A6880889
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796058835; x=1827594835;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
 b=hhkHa66obP4xR64bfVCmZrLGeVNcvdWdGo6RXiuoYgPm7rjyYHopdhys
 wODGYZuQb5/d5/3kOdnN0wQKh5keM+3J83UYqzZ/8WPInDS33/723hHg+
 cWfX/e1Qt9EMZDvRLoyD25ax2sjHs8ZiX18PoBniH6pmGRLEVw1gLxNiN
 JSl0U4z34XGMAdGCGGju2FiAEW5g9f5mWjgax0sjV8nC805icbxS0NXbd
 R8d4nLoAkk/iSUj6sOrqqGeOD6HUtKbJBMM6zjIPl8SIKv7EXx1hBzYXD
 a6HJ/rsLU9DbHWAqyC2nZ2+OgHYyVU3J7HfIAYexBLBdLTU/tskAA2sw2 A==;
X-CSE-ConnectionGUID: Qfdxy3aITgqHBQaxMDyYHw==
X-CSE-MsgGUID: CcE9Ly0XRUq7dF4tgcxMMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4901034"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4901034"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:13:54 -0800
X-CSE-ConnectionGUID: 0WvpRXg9Rs2hrEKtMYnD8w==
X-CSE-MsgGUID: Aefr6sKoRHWLql5zB0HyKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13315506"
Received: from newjersey.igk.intel.com ([10.102.20.203])
 by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 09:13:52 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org
Subject: [PATCH iwl-next v4 2/4] idpf: enforce strict ordering on BE when
 reading XDPCQEs
Date: Mon, 30 Nov 2026 18:11:18 +0100
Message-ID: <20261130171120.2847833-3-aleksander.lobakin@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130171120.2847833-1-aleksander.lobakin@intel.com>
References: <20261130171120.2847833-1-aleksander.lobakin@intel.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Little Endian platforms, everything we need from the completion
descriptor is read at once, while on Big Endian we read it
field-by-field. Depending on the compiler and optimization settings,
reads can be combined or stay distinct. The latter leaves us with no
barrier and with possible stale completion index or tag.

Change the logic a bit and read only the "readiness" field first on
Big Endian, then perform strictly-ordered read of the cookie after
making sure it is valid.

The Little Endian code remains intact. Found by Sashiko.

Fixes: cba102cd7190 ("idpf: add support for XDP on Rx")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index 1d8ed7ac3e17..48320ea004df 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -236,8 +236,7 @@ static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
 #ifdef __LIBETH_WORD_ACCESS
 	val = *(const u32 *)desc;
 #else
-	val = ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
-	      le16_to_cpu(desc->qid_comptype_gen);
+	val = le16_to_cpu(desc->qid_comptype_gen);
 #endif
 	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) != gen)
 		return -ENODATA;
@@ -247,7 +246,13 @@ static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
 				IDPF_TXD_COMPLT_RS)))
 		return -EINVAL;
 
+#ifdef __LIBETH_WORD_ACCESS
 	return upper_16_bits(val);
+#else
+	dma_rmb();
+
+	return le16_to_cpu(desc->q_head_compl_tag.q_head);
+#endif
 }
 
 u32 idpf_xdpsq_poll(struct idpf_tx_queue *xdpsq, u32 budget)
-- 
2.56.1

