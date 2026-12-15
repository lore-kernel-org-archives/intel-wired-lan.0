Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122E9606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PZVBpkBe;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k1sQriuz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBDD680A65;
	Tue, 15 Dec 2026 15:06:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S0l3p15aDY_t; Tue, 15 Dec 2026 15:06:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4327980A70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347216;
	b=ErIGc+1Ck1/ACyUM7aZaKAG7MhElRWtbVZQOORRhshU/dUeIxt6PcyFL1s/vP5Twz/1l
	 s3LkTQTUFQZfAGnRtNG3o+d9OXQqi0wAssNHmKvfr4QuAygm8kihfzPB3kIVPPneQeqVa
	 7XxhFYx1mNMCeiMqE56oLH68YtCxyLNLy57jl3342jqp1iu903aO3gvrIOHU8yfMnoPAL
	 9e0jt5OL3y/l7rAAKZHP9A9UgR7Z2rpE4eRI9bRrs3JlB1PtRIYZIexB0Haf9jDCcfzIi
	 eZ2hdmBR8XsK9Oq+KKqxui9dWO3JOvbHXDnqGOhZbw7V3Q32s6j0fBi8FZ059ZKYVvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347216;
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
	b=J4WvsdEpQo7nyp4g67kx+66GJjl6cMg6A0Z80X4uE6QYMT7a3Cb+bvQMxLmytko+9wyJ
	 A2gXrS2dAjjF/kHrhX1ruzKUBsuMCaMuHryWA+nNQWMeMPhJpTU6FLm5qZgY2x/TO5YTO
	 aLOx8Y9Jjps2uKhXcYb1BKcEX7ynq0EpdAD5+4hgn8QF5EpKrSA/+AWAeLmVgBlPUzuYU
	 xht5l8u50pBDcEXLakNIHbKgHU5TvFFLYQYvOAvSUfK08BZ41I3pB9Uv9ZyG+1/eJ24X5
	 vOgiAy0G4yNLm0UlOzdrdSfPNYxeh/aAcFVgvDn1IrRADY/+ICaSBTh9KKOZi4xmeag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797347216;
	bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PZVBpkBegpUA/TfTomHazNN4XKoED2KbA5HnQPvDJXTq3GvqUpNLEpd6758heg59v
	 NNY/U3fSiB5JcvDCS2hFgHS3r5G4jP+cQ4WC80iYDBr2FDkEAiKoi+afWUIG/Ktkkw
	 UMBXgMYc4BJlUfXpfApJc50qlgLmpbMfNuMH6DjYCgI9t1ImMBp9y6RyjKQuBR/kg5
	 XZ8Qan4bozm30bydsp/7NYhAiukF5SDCF7d82WhlbS7WVq0DQ+NgbLah0j22EQFnJz
	 8aECFv5WU6pd3VYKrQDdC7tA/W0l7MCiTu8DRDEKLYY56UwNZaovtPDQfAAy2nQ233
	 L9DzW3CxhFsvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4327980A70;
	Tue, 15 Dec 2026 15:06:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 552EEF3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3B62840D06
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fj0Y42ownKoQ for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2B67740BA9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=k1sQriuz
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2B67740BA9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797347214; x=1828883214;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ByWK1YCGVSNc/h5YBvelTmidZVWgMT9x4ETZP67cNCU=;
 b=k1sQriuz7NtWSiMHcJ17/wL5BEgxNh1NJ6LcLb43TrWF+w4xglEIjuef
 TtJyELdpGFOq8sZpG5pSQoCJdDTkS3WeeAfPBRLH+2+dhIdyBmdLkuTWt
 DhZtP0AlXEOwGIQ4WUb6ykUamM+LwwYHBFSCfKd6YJooroFHY84DTSqD0
 ZIy71snljOtvj2Aw9my4HzL9uKXf4TUxD22XgGK7/UJc7DvVmlHlQ/zSZ
 aVC16yT47kYfyVwojDGbZiX//DNj+ye+6ursI6TE/xIQCFXrwTR3fO2Yv
 8t7W0tHwZdLfwrvDdNaxro5HsbrEoSUE30Dr1F3wnafm02vaIiqifzWxi A==;
X-CSE-ConnectionGUID: +/8qgxx5S6CD5db382pgsw==
X-CSE-MsgGUID: m7Mtk0Z/R0uLxt3F+z8rpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6328607"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6328607"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:06:25 -0800
X-CSE-ConnectionGUID: Q0Ov4800RmuMNxMOjISKfw==
X-CSE-MsgGUID: 2HWwlOCKTcOLwmkrcjiK9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17698871"
Received: from newjersey.igk.intel.com ([10.102.20.203])
 by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:06:24 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org
Subject: [PATCH iwl-next v5 2/4] idpf: enforce strict ordering on BE when
 reading XDPCQEs
Date: Tue, 15 Dec 2026 16:05:21 +0100
Message-ID: <20261215150523.1754126-3-aleksander.lobakin@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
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

