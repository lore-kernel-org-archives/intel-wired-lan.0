Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98877606A33D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 17:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Zw7rsotA;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZoNWAHbl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 739C760766;
	Mon, 30 Nov 2026 17:13:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B_3q9Dp4Vo1g; Mon, 30 Nov 2026 17:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B5DC46076A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058834;
	b=LsOgLEBaT24xftsyCzPzA7ufFhWHPnrYSfbSRb40g67+CZIWZY0NToIGUOw7TIIdA0fZ
	 kjMX8q/b7ImUt0xT391OcWeXHmeli2z4EyivnHn1r3ENb8c30beasHvxk5IL5Ktgsb5OT
	 JuC/m7/hujITEO6PQQ5BywZJuRzfqmbaFpmrL8U24aKdfNyfvEemd3qr3sYPkh8Y30/zp
	 PofTex5GJbEkCrPY9tnPGB/fB+Hn3b2dNnI/FSC0M3/2A9zCdMwGwBDQN1aw89W4GDK0w
	 5eu0Hj3hSDGK34KvAgYzaxc9/zfJuLp/tMNz5iCpffnKoQbC824JK3b9QfHgkpujbSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058834;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
	b=MjzH9K6zNuz6Khn/umAcNn6ZG8CRO3k0BMCQr6ne0zprA0yCli8ZlkP24XFYWgS16Lll
	 y3Z4l6ibOl9r6g1I9JV6joBz/KDaFC+e3wUUHBospwWfFJGk1/CMfLRCK+8oEaArkZTPj
	 nknlWrBph2FW5nE2qvFCWoXY1M9cAMk+mgqQ4UcekdjYqQJqtT78OCQEStmN5F1Ge77vc
	 gUuc8X5enrMgzPIVNuon8NkSjW9icV1uLl/uW42P7tG/FzkhfFgLph3P2AtnNIFyCstrF
	 ktjvhCehtTOsm7TrrWiicvf5kqORXGFInPbcnQ8YqDYfijO6KxPbKio04LwRbVyk/Ag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796058834;
	bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zw7rsotAW4xwNzxHbufyRgAYqz6YO6ubmRoIYE7t+ZEXrLZpRhKpuSOSjP71RWgm4
	 7K91BS8+/TOdPj3hwaP03kiG9QvH7w5AinH2djbNGWucpp7RnqmF5SH/cT04NlUCsw
	 f2kS18fT/PkyteVRZl6fWjyHTE2KvWi2rukTij619HuOM7TpM1Siq4P+tQyE8UCLXl
	 xt1O9BQ4KipFyhitVHe4ixyeYn4LuGtCj64UiEbBJ+o+k7uYCeRuFRL5BxpcVQJ9le
	 AgwNfjJFD04lljl4ZJVd3lWJRNbh+vz2gjfw33PPYDCMN93Elx944TWfEmBIolWUu0
	 lT3V0J37NmPfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5DC46076A;
	Mon, 30 Nov 2026 17:13:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8241E49D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 73BB6809A7
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4iF_-uGtYQ8l for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 17:13:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C861980893
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ZoNWAHbl
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C861980893
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796058833; x=1827594833;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
 b=ZoNWAHblmEoBAPFVUhVGrpTiwh0NfSu/lwRxLvinTwlUesLEcMiLXTFR
 oGw+nEviPdbjMhk+R9kErAGrSBK4m5uEArt0/sck+l9nAY0AqjHYvSNF2
 bPgOzhd/zDL2Ao2QrBHW8W1DKMqlqtiS1iRxdCLxNzRKCi2Kgg2mMjOny
 1dZQ2mMBEo3oMWr5gN8ajh2QwIG04t7OeWTAzNQ0mWdvuhFEsD+2BWVde
 4DQA/PBSsd/9RMw0I/Zw+N7q1DgrJICufjxtpLLKEH1/AO1XYIvt7O57L
 bWURBkiFD9YfaSQRW//agqN7DkBarCPSPOUethu7cVeDWUKbIKFrcW6wQ w==;
X-CSE-ConnectionGUID: 4ecEMpWHSAmTP7fHrBecPQ==
X-CSE-MsgGUID: bGj2AtdqSNG0y9bjpW3a6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4901030"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4901030"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:13:53 -0800
X-CSE-ConnectionGUID: r46aeYT4SLmBLJj1EiuFxw==
X-CSE-MsgGUID: u5Iihs8qQEii0/F2lhHLWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13315502"
Received: from newjersey.igk.intel.com ([10.102.20.203])
 by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 09:13:51 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org
Subject: [PATCH iwl-next v4 1/4] idpf: always reserve one empty descriptor on
 XDPSQs
Date: Mon, 30 Nov 2026 18:11:17 +0100
Message-ID: <20261130171120.2847833-2-aleksander.lobakin@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

idpf-powered HW requires at least one Tx descriptor to be always
free, so that head and tail are never equal, otherwise the HW will
deadlock. This is already taken into account in the XSk xmit code,
however, not in regular XDP Tx, xmit, and XSk Tx -- these are much
slower and are in fact almost unable to trigger that.

Either way, be better safe than sorry and always reserve one empty
Tx descriptor by passing `free - 1` (this can't underflow since
`free` is always at least 1 due to this reservation).

Found by Sashiko.

Fixes: cba102cd7190 ("idpf: add support for XDP on Rx")
Fixes: 9705d6552f58 ("idpf: implement Rx path for AF_XDP")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 2 +-
 drivers/net/ethernet/intel/idpf/xsk.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index cbccd4546768..1d8ed7ac3e17 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -351,7 +351,7 @@ static u32 idpf_xdp_tx_prep(void *_xdpsq, struct libeth_xdpsq *sq)
 		.xdp_tx		= &xdpsq->xdp_tx,
 	};
 
-	return free;
+	return free - 1;
 }
 
 LIBETH_XDP_DEFINE_START();
diff --git a/drivers/net/ethernet/intel/idpf/xsk.c b/drivers/net/ethernet/intel/idpf/xsk.c
index 5a0a1d8a7a86..ef079d2cfaa5 100644
--- a/drivers/net/ethernet/intel/idpf/xsk.c
+++ b/drivers/net/ethernet/intel/idpf/xsk.c
@@ -294,7 +294,7 @@ static u32 idpf_xsk_tx_prep(void *_xdpsq, struct libeth_xdpsq *sq)
 		.xdp_tx		= &xdpsq->xdp_tx,
 	};
 
-	return free;
+	return free - 1;
 }
 
 static u32 idpf_xsk_xmit_prep(void *_xdpsq, struct libeth_xdpsq *sq)
-- 
2.56.1

