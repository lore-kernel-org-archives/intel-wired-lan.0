Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45845606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=epRg3QU8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xzb+G4Iu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AD0240CDE;
	Tue, 15 Dec 2026 15:06:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mG-oVek76K8y; Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 98B5E40C88
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347213;
	b=GP2dbj18tbuP8xbY+hVq+jiYYFseAphYpinW9TD4jtg/YWHxAy/1hbp/ifxPROxpZivs
	 3OQsieG5gp3vFRIyPtmL9naVJXxa3bJ/tZM3FwlqI/xNxVHTnOGxvH7HwJ7cajbrqRai+
	 iXGXGfS1DIRzwd64Ney3WJ+JZa8dzs3KMdrxgX7inOk+zQLhaAzDlhOY0np7a0+J/kAj9
	 6g3jwKDzTJznJ3YrBAXJ7CXjKlaPqPBIrx2r24mvEXMSTcI++2fDXC61yqG0d9vftZl6C
	 iUFC8tC8109DVflnpIqnOpjXKiWKbsJrDNAtvj9UEXO8JO7VmFOMjWIC3rMiJZ8PccA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347213;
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
	b=rF8QBVrTPymXxld1ATEcIKUch5xQH20K6HTJj8zJqsQJq9ofA2/Cqf14CTyQlejCed1t
	 QvfbjJhAtG6je6ATc+NkkdMScl1ptm9JDQUq1UR0CFIcOUkQ7Pc+V2woUtbGDX8TGhJWB
	 gh0bb7tHPM9q1mJY2Pns+7EVX1XZWHvQsEeL83htzmQ7tjb1khjJQsDQogiuXsH5GUjJy
	 XZciot7NisM26kOaex404y1quvEmSsfsVNFf6+5NZ/iBJuvi8KfemrtknHJ0t4DFicyVv
	 U+cl2yVlRFkv2NaBtdK7dZ5eFGQq1e7jNw4a4J5VnU5l+qdW72L3kqe5erEOIZqbU3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797347213;
	bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=epRg3QU8EFcrjTptjCqBIz7/FZBfvZxD4SBr/RuO9dJ3k4/UfSOTZKjf0IG6wy3WU
	 heG2rNf0ueqeP9pSWu2mDZ62jeFa66ngDhMtI83lbJdVNqfR6VJEsPMk9M8+hzBdNw
	 UdgNEsT1D9HIjJ8zN3uMHrsWRrsSCUe7QaoZJORZJBz4tXvRM7yUzcjtQCJc0Q6V06
	 DwczAp+YcQgpd9GgJex3fU8G9gSkH8fIR4BTC6soFSVHbJhHI9JAltKhOvIfrxwHbj
	 /811KW02CEvD3RTlBcVPjB57udVJt1YWS2tCstuT+komXgqumHUonQeG9xYPK3aKEB
	 j1eMzaNBY6BtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98B5E40C88;
	Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CF8CF372
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C1AF960A5B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dh2KWzA-hO08 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:06:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05F7E605D8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Xzb+G4Iu
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05F7E605D8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797347212; x=1828883212;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=K2eaO5KthBm6xqXpWKBCvrCFiONFqgpc2DtBPnCprW8=;
 b=Xzb+G4IuE0WQbBBmE24yJabHmVjaouOnxLSN+qcGovavo6AjCdlHYvGj
 znY61HLTvqUkpg3YZschDPNbD4Xy150ocL947da05uhxwHUwcb7hGwA/T
 9mWru51Y6giTWpQOy1Abw7IilWLcyQnnCcIqGM7W0BS/pURm55NEv259M
 +UBI454UDMgpRQOOSQ9edU42l6Yv/OcwHpdVubkoY64K69kQnN4Cl6Bgo
 r8QBPaAENiDxiRRIAvZaQGqcEbjpsQd9qWgQdK1ki1Dd/SU9/61z2fuw+
 O95qIJf0mDofd+63M/IfCektXHKfYQmJhNcDtOjNTZ+HwWM4UVr8+CH4O A==;
X-CSE-ConnectionGUID: RUEMNHYEQGyCi4AOtfVU+A==
X-CSE-MsgGUID: wew8DehEQAqQFnKWkdiFBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6328603"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6328603"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:06:24 -0800
X-CSE-ConnectionGUID: 7RZbJoakQEW220aXokWlWA==
X-CSE-MsgGUID: V2kIt717QYOqDYVZoARD0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17698863"
Received: from newjersey.igk.intel.com ([10.102.20.203])
 by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:06:22 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org
Subject: [PATCH iwl-next v5 1/4] idpf: always reserve one empty descriptor on
 XDPSQs
Date: Tue, 15 Dec 2026 16:05:20 +0100
Message-ID: <20261215150523.1754126-2-aleksander.lobakin@intel.com>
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

