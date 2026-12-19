Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456CB606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=J53ZPHt3;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WM8fXglr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 220BD6104C;
	Sat, 19 Dec 2026 00:24:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SCY_rjw99qHK; Sat, 19 Dec 2026 00:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 87A0C6104F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639857;
	b=MmBnfcF2oTXKfR/sNVsE1eQedFj/ingQTc5ng9NtjPm+ExpHnj8madhHKYdKlMNU/QlU
	 DCd6PsP5SovownvcHNQVOWExIrkvj3HbUfRfiWLJXHPASVJ7sryul2Gyrtwp7XhixYyK0
	 v/c6889kU3szSRHFtbQ8AYPBzHw8m2uaxZxgHgh1SGGlydz4nRgqJTS+mTAJmZBjmQ+c0
	 YinxtupqCx2xCAjIxt5QZ00g54enYCsBV1G8m/Q09JGNCWFL+DRltLBBW9lsXhFvFmCY4
	 jUxr4uTEOrlGWOmqD74e6KIymzBPkwjhn63BIeIU/OeZNc/p5SHmwYJWTdqdR30Iy5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639857;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OSGiW+IFfeK9pdCIrGTIOKv6ZrsGSxyFjUEteuxT5EM=;
	b=fmrP6A7oDL8kXwajp92M/mY4p/Y183hU/sjaNXpbQ4NhHJX3hqZdG2mRPfavipHayHLP
	 FvlE8F+ii4RtXitwXxljyyu1KVpkc5d0TeYXeHyTaKXsvXbMWQIiyiUIOhHHIJ71J17tn
	 nFZBIJWX5zx+S//KOa2FQi+Y2L7Opjg8AOsSK5sPIyzXDoh8wfg3LhrpiotDxE8UJaRfZ
	 Ji8p4nxmAo+4CK8+J8ugcj2lVOtS1gOLwANzXZaH12CBYsusBEhwGeA0Z5+yr3MqykXSC
	 3P43AL8XmUUt4/g+MVRfXjjtWO0c5x1b6MMT8p2CqNQe+gUWpUISonplvibXTTodwbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797639857;
	bh=OSGiW+IFfeK9pdCIrGTIOKv6ZrsGSxyFjUEteuxT5EM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J53ZPHt3/A/qZya3xScHH2QiukUPa640MDVQhvu/PMI7BtvIXJJZATJb0ucnKv0Wz
	 08fJB2/Fzx7P/81+gk8gP/nIuFaoFi28IpIhs03V1J8Yb6N0bNNDsez1kdGRsIdlvA
	 VzfCxr8aHkfYjbcpk417rvkWIVy1eitbh5CtlS2c9GNa8C2RLporkOV/XzWjxRRaFq
	 /CcFrz7bAnqGn/ER/B44QVjtm6LGr56n3oTcGIZcGaUnYGuR8Yxyki6T4FXag+os7z
	 iUcvgoHCpuZyZxewlNAOxEhUw45OhysaHJIacjDrtycoyKm0RaOR8eDIvuOUS3O+oX
	 kMfJWl3UkYFjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87A0C6104F;
	Sat, 19 Dec 2026 00:24:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CEB8364
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2DE7B402B0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfes5oAiwsqY for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:24:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7F16C40070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=WM8fXglr
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F16C40070
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797639855; x=1829175855;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=OSGiW+IFfeK9pdCIrGTIOKv6ZrsGSxyFjUEteuxT5EM=;
 b=WM8fXglr3miZCWj0o74wTbfTGNVziLESmyi1PQHH75RIW1LOTN/AeYGA
 jqPAWwDiUED0zTagXzbuiYZWhnBVqSO9zsEQSTG72EpF8cPcU7ik+YPOJ
 /DV94WAkyefxJHWMvSpUbKXqbKXLTablZuZm+SabHtVKVHyxwUSNfYzAt
 14lcQsAxyVwkNchb8hhxGubDfckmuArQ3qp9h/HCRm2LgtZQG81ZRG39O
 tsy5HLd2VGD0RgmyFTzruvO5O4rd1Wh4+UCQ1g/nhDKuz1dyO5hRwnflT
 lwHb+0aqehuH31+wWylbMrScqHHPOZ9YFT7HEL4CWdB4vwfpulL6JxNq9 Q==;
X-CSE-ConnectionGUID: yPH+L95CQy+FzF3EsS3YPQ==
X-CSE-MsgGUID: GybZe0GKQZGU6tQXCs4OrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6854837"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6854837"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 16:24:15 -0800
X-CSE-ConnectionGUID: /VB6hPLAQKeeo7kayBoVtw==
X-CSE-MsgGUID: lhkvV6KGSBCEaZKe8cJW8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18665795"
Received: from gklab-003-005.igk.intel.com ([10.91.173.16])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 16:24:13 -0800
From: Konstantin Ilichev <konstantin.ilichev@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksander.lobakin@intel.com, przemyslaw.korba@intel.com,
 aleksandr.loktionov@intel.com, samuel.salin@intel.com,
 Konstantin Ilichev <konstantin.ilichev@intel.com>
Subject: [PATCH iwl-net 4/5] idpf: order splitq Tx completion reads in
 idpf_tx_clean_complq()
Date: Sat, 19 Dec 2026 01:23:58 +0100
Message-ID: <20261219002359.3255522-5-konstantin.ilichev@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In idpf_tx_clean_complq(), the driver checks the completion descriptor
generation bit before reading the queue head or completion tag. On weakly
ordered systems, those reads can be observed before the generation check,
allowing data from the previous descriptor generation to be used for Tx
completion processing. A stale queue head or completion tag can cause the
driver to unmap and free Tx buffers that are still in use by the device,
potentially resulting in DMA accesses to freed or reused memory.

Add dma_rmb() after the generation check to order subsequent descriptor
reads, as already done in the Rx cleanup path. This assumes that the
device publishes completion data no later than the generation bit.

The issue was identified by GitHub Copilot through AI-assisted static
code analysis. It has not been observed on hardware, and the fix has
not been tested on real hardware.

Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index d87f2a3d17ee..45a22147fc23 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -2250,6 +2250,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
 		if (idpf_queue_has(GEN_CHK, complq) != gen)
 			break;
 
+		/* Keep descriptor field reads ordered after ownership check. */
+		dma_rmb();
+
 		/* Find necessary info of TX queue to clean buffers */
 		rel_tx_qid = le16_get_bits(tx_desc->qid_comptype_gen,
 					   IDPF_TXD_COMPLQ_QID_M);
-- 
2.47.3

