Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8AC606A327
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 17:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hWhv207r;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M4QDeK6V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4586B4066E;
	Mon, 30 Nov 2026 17:13:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bAcj5bT-0pSi; Mon, 30 Nov 2026 17:13:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A65154068F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058838;
	b=UpM/6lahBp+cyyJFQzLhgrD4jlit5TeS5kUMttL7tzNEwGBpm3sPMpej27K1UI4GHaqL
	 u948yHbDuU8g+4AZnvG7TiOLjOCdmmDpKIzbBLtoAtsDJlVR6fdhxs12rCvv8KiW4vCmP
	 hOKxW0WkJbPaEvYfs2dhoseQ+0py1ZCr02sN/ofg5+ygvBUWAaHs/UUSnGsigH7RW1o+l
	 V/pzzimKagViYbpQDBdJhUHa/ynbg8ELp7nBYwIHNmSM60Bz3xHSrDrBxgzanZkXPhd5W
	 UZRTUcTMdnwheeKoy+7AjzhSf0QoYyiIYderkJtuuxXHuGcnylz8OQEPNmmu7dg2L9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058838;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cwA8mUNifPT+/0VuJYnz7eRG5FXBxN1RZayNPPc4/bM=;
	b=HuLnVzTRVhkk+fuTuBUU4B7jPJDVfAIsDdYcJHhPMmPNhnsgzWh/H1XQcojsNO1rzBO3
	 JreCvjfya26g/LPzXMARu6EhDWzg6iX0/cMp2HiwBinesCw4xyt1qGuUZwbYLAgs+4deI
	 s9lZGITSg2sV2GB9oQjjqGhzyRIx9wjnAtDkAYQodxk77jCRtdUP2SZtdcVAjhlMYa3rq
	 ZDlkpfeNjfgoFacw07e26kv1M5CsqzATzsq2KEApOpYV3rarJ3ROLUWew6aDaJwIFxniT
	 kE3rTlUfQX6WGG/TaCWx4zaNQ4UWx11ECSdahiQQiJpZSZXu49JhaXPKsy3KAWUCQng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796058838;
	bh=cwA8mUNifPT+/0VuJYnz7eRG5FXBxN1RZayNPPc4/bM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hWhv207rNfl+GGBGY2PYPl8xaZLbs1zmbQcXVVnlkjRvbyx8QFpngYXJZry78+yhY
	 wliUO7Bx8Wk8hwyq/uI7JTum++2oES3o1Na5uxMOpnPE+Be1UZqLBsFjpqoIHoYzSM
	 xH/K55UEK6GTLnppuHx9WCUNsTBCiv9QBHm1ky8KKPqKPHQ78z4k81m1kyFfYLV9L9
	 lsLAR5I2W1nfHZneod7iYgpNDNpD2QKk0hYW9lMMd7k8l56+T9nKPcAdd+xHhLFvBV
	 qMLefCdBy0/yalvC9rNM6CdEM3atdlhtCXap4PaHJnmL1VQDsZdc/m9fyPgWpRtNFY
	 M8vvQCgRQQd0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A65154068F;
	Mon, 30 Nov 2026 17:13:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 41F9749D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 346D280893
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xj47beMIoHDU for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 17:13:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 94C8E80889
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=M4QDeK6V
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 94C8E80889
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 17:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796058836; x=1827594836;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=cwA8mUNifPT+/0VuJYnz7eRG5FXBxN1RZayNPPc4/bM=;
 b=M4QDeK6VqvGDravu1i8Hc11BADV/btkMhKZDaBqhOp3DoRLT9rTR+3wK
 n7DhbIS/9SwFzGXTV2CLcLduppa2Sqb9hRyZlBJS3xPC7/8U92L9FPou0
 uw+ui7yiuJXmy36AAOrmXpxAEY6fsY2uUqKFO59hp4ZOmUL+62mUQw3m0
 6GZ3IELj6UdiE8EVPIzpGMtqBSr/Y9JTQfUKfaTC+wkqEw50Z2i8Oofu6
 6+vXNwcUyiTv96JgiRZE98PeoRazta6yz/hRGtX0O1RRfbopb7f2e5yFA
 hIO+VRFx/F7qnpi9i1UauAu1pDVniOGf6cHnGGI/nrAxuO4KoR6Lt27O+ w==;
X-CSE-ConnectionGUID: 2WGYIZWbRGil5DC2gl+DnQ==
X-CSE-MsgGUID: kHl74aiUSbGTUFVuVkmKSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4901040"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4901040"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:13:55 -0800
X-CSE-ConnectionGUID: aRrW+C1hTH+NBTmEODLnRg==
X-CSE-MsgGUID: SDBvlYYkTMeAjPTKxVkvWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13315511"
Received: from newjersey.igk.intel.com ([10.102.20.203])
 by fmviesa006.fm.intel.com with ESMTP; 30 Nov 2026 09:13:54 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org
Subject: [PATCH iwl-next v4 3/4] idpf: fix possible out-of-bound cpu_to_mem()
 when configuring XDPSQs
Date: Mon, 30 Nov 2026 18:11:19 +0100
Message-ID: <20261130171120.2847833-4-aleksander.lobakin@intel.com>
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

The number of XDPSQs is calculated by libeth as either nr_cpu_ids or
the number of RQs if the latter is bigger. In this case, although
it's pretty hard to achieve on idpf, passing XDPSQ index to
cpu_to_mem() directly would trigger out-of-bound read of
percpu data.

Wrap the index by nr_cpu_ids just in case when picking the closest
node with memory to allocate cleanup timers.
Found by Sashiko.

Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index 48320ea004df..e6e425625f04 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -164,7 +164,7 @@ int idpf_xdpsqs_get(const struct idpf_vport *vport)
 
 	for (u32 i = 0; i < vport->num_xdp_txq; i++) {
 		timers[i] = kzalloc_node(sizeof(*timers[i]), GFP_KERNEL,
-					 cpu_to_mem(i));
+					 cpu_to_mem(i % nr_cpu_ids));
 		if (!timers[i]) {
 			for (int j = i - 1; j >= 0; j--)
 				kfree(timers[j]);
-- 
2.56.1

