Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D455606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aVDi0T6i;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G1ZySrSd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D51560FF5;
	Sat, 19 Dec 2026 00:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id if1xG3pDJ4DO; Sat, 19 Dec 2026 00:24:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D1706101D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639859;
	b=HUF4/JRKa0NjruN8YVWOtzOtCDXKi6LlsBx24kogEks/tnx1YAiP5VhsS+Uw7gbBtuxQ
	 jP+pnQDzhQy8GUlN4Sffn2dT8gxgvPKpRO6khHxyAxy9uwqYbQMT0qqgepH6+wFW0jwyZ
	 wnXDYB6Sm/Z/fktnZmZeg414mnRo5dquLpT6VPUsFac/sK7wH3p10VsNcNZprefxSlBrz
	 3U48/0YRWgVr8nIiMbRez9/blQ7FPUfoB3j45gMb5FXuSI0u0/aUOxUQq3udHnZLYPUR/
	 I2LiDxbJIG/+I/icTRytbBhPYp3FDF5XI9547E2draP5Dpa7Shc75LGI0oC43xI+nZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CBAfARN9Nabdw4CCMtUS2di0Os8omHkPX0uJvLbnoDw=;
	b=apxYpKDApr0FZzBPV/+F7MFgaL1/NW3DTshck/EM9esbpJL7uEpatSEjjJi66GB2QJHX
	 JlZSi/8h7ODgZTeLZR03/NOFCthwhzdFg0t+B/DY/95QJ3QU84m7mIZA89dTcZXrJcTnV
	 hHHHMjXfi3UP6XuVP2EdZ2GLIRYu6Vsl0CQoOQ9g8494nhIIBXpruAKt3oRsaxxZ/cG9B
	 yo8U9IPZA6wGU0KXFR10MYLQHBrXzrJSNi0yaU9oPxEMShHSIBS15dEztqSwkoEHAJdCG
	 m/2Vl/s3SWEGlGKLa9bwWG4tV4wF6jiOW/623I635Ljqg0QIkt8E8ahMl9kRoXsR1uw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797639859;
	bh=CBAfARN9Nabdw4CCMtUS2di0Os8omHkPX0uJvLbnoDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aVDi0T6ieOcuKl9nGYwnzqPpZF2Mkxb8NwSwOsgBoPuqc/BFzCwgzZn+cvcPBsAK5
	 mAbmbvOwuY3Cq8O5Q7CfaRq4Y4AcFf5vF9GGL0BjkKzwKlOZGr2eXcq/aw1y/FTcIs
	 JkR3vD4j1pWATK6/6WrLKYilFessHM2FeEsrcmsO6N6pLxOuzanv09+EyzYVl7v9Ok
	 QDAvvSNk6tYLR2wbVaoowAoUgpoNcYyTtzawsF5XHC7T2RteSmREd6r/FzJaPhRNm5
	 LGLRzZYN/HdEsSUaB1ZWeaDy+E3FFxQih9ebdgLG/gopTo0NXexn5DpaLhoQJw9pr+
	 11O4wqH7k7AZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D1706101D;
	Sat, 19 Dec 2026 00:24:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FB2730A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2105E402B0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fl7_1NhJZMQe for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6FD5040070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=G1ZySrSd
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6FD5040070
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797639857; x=1829175857;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CBAfARN9Nabdw4CCMtUS2di0Os8omHkPX0uJvLbnoDw=;
 b=G1ZySrSd3v0CWlLaPM9xaDFo04zywy9PXIMjvprhH/o5gOD8vEGANVVX
 1kWbRz7ONxLg6/RBmmnq4t5z+J/hnfzK/aEQYMhK9R02C1Aoi6/hTNIHM
 B4A5vjx3pDTkTisvQaPsT1/h8IJDlSwZZ+UmhdAOyKmvjFgsrmnHm92JX
 NnVpoNZkSm9y9Fn1rv7Z8JNIzji7pmqG59/N8xqsIA8bTSoYlnhTIMR3F
 VyNFpZbRQ2EX3WsLJzvhPIEaV7aRhrOa5+G0IJEX3BpmuzmoIUxi9KuuK
 fMLKTQ3pYUjQWK57poUuiBpZ4sMh7u/IdV9SQUhu60n20OD0sqpQket+I Q==;
X-CSE-ConnectionGUID: 7GiqnIeTSZ2IPTmw6etfCg==
X-CSE-MsgGUID: jtLQprcnSgOF//Iv7vofsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6854840"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6854840"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 16:24:17 -0800
X-CSE-ConnectionGUID: jBwk0vCITWWr8ypwYJf/mg==
X-CSE-MsgGUID: iVudVDL7SHiQLD6m2I1tJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18665806"
Received: from gklab-003-005.igk.intel.com ([10.91.173.16])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 16:24:15 -0800
From: Konstantin Ilichev <konstantin.ilichev@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksander.lobakin@intel.com, przemyslaw.korba@intel.com,
 aleksandr.loktionov@intel.com, samuel.salin@intel.com,
 Konstantin Ilichev <konstantin.ilichev@intel.com>
Subject: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as one
 word on big-endian
Date: Sat, 19 Dec 2026 01:23:59 +0100
Message-ID: <20261219002359.3255522-6-konstantin.ilichev@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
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

On big-endian systems, idpf_xdp_parse_cqe() accesses the queue head and
generation bit as separate 16-bit fields. The compiler may generate
separate loads for these fields. If the device updates the descriptor
between those loads, the driver can combine fields from different
generations and use an incorrect queue head for Tx cleanup.

Read the entire 4-byte completion descriptor with READ_ONCE() and
convert it from little-endian before checking the generation bit and
extracting the queue head. Keep the existing optimized little-endian
path unchanged.

This assumes that the device and platform provide a consistent 32-bit
descriptor value when the new generation bit is observed.

GitHub Copilot identified this potential issue through AI-assisted static
code analysis. It has not been observed on hardware, and the change has
not been tested on real hardware. A powerpc64 big-endian object build
with Clang 20 generated the same polling instructions before and after
the change. The change guards against separate loads that a compiler
could emit.

Fixes: cba102cd7190 ("idpf: add support for XDP on Rx")
Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index bd342de35c2e..c6e147b38a70 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -236,8 +236,7 @@ static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
 #ifdef __LIBETH_WORD_ACCESS
 	val = *(const u32 *)desc;
 #else
-	val = ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
-	      le16_to_cpu(desc->qid_comptype_gen);
+	val = le32_to_cpu(READ_ONCE(*(const __le32 *)desc));
 #endif
 	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) != gen)
 		return -ENODATA;
-- 
2.47.3

