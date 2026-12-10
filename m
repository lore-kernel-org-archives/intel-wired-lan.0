Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F03606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 08:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TxkyYlbZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GstIqhiU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 083CD40B71;
	Thu, 10 Dec 2026 08:16:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lbItSsyo09ZU; Thu, 10 Dec 2026 08:16:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 46F2340B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890608;
	b=tLNCrJEkIPQy8MxZ14c/OUz4ReGO+m1atVA4ktXRSkgeDjM1BQ2xgps1YIlew8OBD666
	 a/r0yLQDnELz+Ert0LqnKurny8wvy9rTYQhrGMus+wq1XyHddyKrjW+Fv2UYdrzT/sNU1
	 WDnvLe6Lw1amlLuP2K3ftanHpuOIwsLiwxrgdv98trvz4g+ePUuH7IPQwplD/M1bGcCi7
	 KLrLV6zbxVM323Q4kbG9rFzNZnwEUEofTD6qp3Cq2KWjhgOy7FcIBUOTFh66ZETXqeEqq
	 zOMOqh7r1zugE0ysyXouJ3n/qkca8TGiPoSiVzzUV/vuPp1Z3ht9DIeGSMmV60kUeFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Cc:In-Reply-To:References:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NozbUy2J3Q9ZdUtomiBPs0mAyccCEl9DfHZjyeghYq4=;
	b=rmOeq806RQFeDJFApvEco0tq2TbDXvzZfJ3HizMLKJQyiDT/+AKRDQSMGE7vIToCof7B
	 srtwtXTIir5s13BGGr/npRgeI5G3vmCX/5G1po2vk1CUQYbrwSVe3i9A89Rzf3JCeTaLF
	 5tgzSOXbiEQ+fo6SPn7/lkJzMTizBSQSw6EJqFwzI17AYgr3vzn3EZuy4bBTJ1htPJwLF
	 DGCDsO+5jIvCnQWVlp2taOG81NgG2g9ShjVazhReNWnbnmmnY4ZmhSN18dRmncCPr1wSB
	 kPcAXr3z6KJCVdthQgy9o5QIgqqGYWEwZkRuU1e6JeIBBayW71cM5/OUA9ARgfiSGkA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GstIqhiU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796890608;
	bh=NozbUy2J3Q9ZdUtomiBPs0mAyccCEl9DfHZjyeghYq4=;
	h=From:To:Subject:Date:Cc:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TxkyYlbZHrCiPNBYpjiMrkRP3sRqNStA10yrUmtVrUy/7qpOMq2lniLj4++5Nx7Gg
	 83cM03Z5BNqGBiQ+KoHr2VnPHf0OyCHbsI7yJNorl2vp9ewakSowVnmd4tDQy0tnXF
	 b3sYo0RDM9Y075zxCf1Opvdio8a5EwV5D6sx7Ujsjex5jTkEJR4aIP2D1adxxSL940
	 roeqbZmumCkW/b6agrwOzdlxf+ksNS9y+sTKgLOrvFsa2ZleKzDlIe4Sf7VkOY8+ck
	 ndtPu4LEbehSQt6BLncJCBxcwjXC0ONUMSNFV/G1LKTxPAj55BR7lKJv5bv+o6/j2Q
	 HzRkma0JRtVAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46F2340B38;
	Thu, 10 Dec 2026 08:16:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EF1D0372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:16:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E0CFB40B38
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:16:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zgyFKazu4Ka5 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 08:16:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C9D8440B37
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=cldlss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GstIqhiU
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C9D8440B37
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:16:44 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5273da69b9so285547266b.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 00:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796890603; x=1797495403; darn=lists.osuosl.org;
 h=references:in-reply-to:cc:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NozbUy2J3Q9ZdUtomiBPs0mAyccCEl9DfHZjyeghYq4=;
 b=GstIqhiUVdSpqyGgucgKsewAkzriDwFKB0e4Gv5NX5gnwAPR+ujk2PGtpNO1wTFVrF
 HkMaa1m0mqZEnnmQMzst2ofWBv8uKGy37EOyL0OPWGhKyUEBrCWuCfJUr2U6rJJGCCV+
 BMRRIEJHCaIZ1wdkIFkzx5RyRXdO8MW79hMt/lynnqYofFzAWr+d2FqfqBesUIJieRY8
 a3qexBGA/74mMmG05TpRk3jQT8n+XsJ+MOeUIkXQMj8dF0hyaZl6W4hrmPhCoGRo5gXc
 09lIMJn7zXL/bhgoEhvlrWkx/q20KA6pu8doD0XTHiQylBgii8F+NpgU2xw6DEdYXTc1
 rrxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890603; x=1797495403;
 h=references:in-reply-to:cc:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NozbUy2J3Q9ZdUtomiBPs0mAyccCEl9DfHZjyeghYq4=;
 b=nM7KY0EqeLERbig9NuGlGrShIEkjajHZzf+KNd3SgUAI4dK8Qnajb4BpOLU0jxySDj
 DVczK1nGRnidqSdbjo0iBmpSZLaw/dgzxHzz/BjIBKZSFHvWTxzybnUbt+iDnTcHFaNo
 TzXyyMHxdvVfE50khP15ZUXZ2CH6ptXSzvO8/iEarNHC0PVQh21Plo5O8deS95th5Jnj
 MUyW4EXiwT2GMZrRytp9S74b9bEtbWMRbSBud9+3n2VdXMspuNadAE/pco+teXPMymmh
 73xLBbFiZmpSC+/E7a1+cXwnlmartkgAkeVxTrcFUQlLZSdNgdEeXcK2a+dW4pX16rPg
 QyeQ==
X-Gm-Message-State: AB4q+uF5ShL4Pmu7Uqjhuooffv2xzGhv2ZEXMXVKrkLIREZeIGNtZhUY
 kbbJbSlEU3zRjDtBvnkkjKBJRYuv/S8XricmTlkRnxQBk0rB9P715LXtN0Z0foS1/HGgag==
X-Gm-Gg: AZFdTZfm04pAXbwoQWfsYTx7YuGIvtG6OjRBGWIZp5u+X9ShBd1zwiouxWwGAy+TGDh
 lUEc2ohaYtXKpIuCxOYzCSfotaSCJC8zEByNCkoJ4E0c+GZ4Nv4saUg7/AFuxUMI8UZBAbD3a/O
 5KqEaKFA+0cvm189sprK6GabHmJzBxObg0WVlqlZyGlxHpkxqU79itclGNqw0SoonIyZLQgwsPq
 iHIn4sAVNicW/m4W/6mjnx1jx7oqizaWAN4Nnb5XuhbslC6cc3tpGXlvjBOARcfdCOwxDamG6A+
 ycUBWEPd0dhtPAxkZD25KaRneE6mEj6Xtj3wjsIc2nRf7qK7M3sPrd7O/teTchJ2vgdkivFffsU
 yMYO6GOuGUfYSzhPqc2mI13FPCSYOww1TNA+k0QNYVjnoAtVdjCTp8D6fXNrlnxAMa7RyOpF9DE
 2rbdZSNVS53o5w8Y466t5bEh4kb9Rhsi2Zkcg9EFc2T05DZ2c0ZFXsBmmjZdZQP5DdOI3YcoXbI
 rmUR30OPT+D5eQ0jjcex6YqhGja94xMfu4wrpz7S4i+/z8ZvvWLFy93fDLZ+k2QlJov695fyRrv
 o5qZdvEOn4YV/jD72c7CNw==
X-Received: by 2002:a17:907:2d93:b0:c3e:f39b:2286 with SMTP id
 a640c23a62f3a-c5595e00377mr384981666b.0.1796890602329; 
 Thu, 10 Dec 2026 00:16:42 -0800 (PST)
Received: from gmail.com ([79.137.174.228]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf823dsm163344666b.37.2026.12.10.00.16.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 00:16:41 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net v3] iavf: restore queues after failed VF reset
Date: Thu, 10 Dec 2026 11:16:29 +0300
Message-ID: <179689058943.98344.13727634075299325072.iavf-reply@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <sashiko-outbox-258904@kernel.org>
References: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com>
 <sashiko-outbox-258904@kernel.org>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for the review. v4 addresses the three findings.

1. iavf_request_traffic_irqs() now binds each used vector's NAPI to its
   IRQ after request_irq() succeeds. Partial unwind still detaches
   NAPI before free_irq(). A successful retry or close/open restores
   the IRQ affinity notifier.

2. The finish-config worker records a two-second deadline after a
   failed automatic queue start. Both it and the DOWN watchdog check
   that deadline under the netdev lock. Statistics can still wake the
   watchdog and run AQ work. Those wakeups cannot start another queue
   recovery attempt before the deadline. Recovery keeps retrying after
   the deadline, so a persistent failure can still cause periodic work
   under RTNL. The deadline applies to automatic queue starts.

3. If a local ADD send fails, iavf_add_ether_addrs() restores both the
   per-filter ADD marker and the AQ ADD flag for eligible entries
   from that batch. This covers the single-batch and final-batch cases
   where the flag had been cleared. It skips pending deletes and
   primary-address changes that ndo_set_mac rolls back.

The v3 resource and extended-capability gates remain in place.
Recovery still preserves pending additions and deletes without
replaying acknowledged filters.

All 104 upstream source-extracted ASan/UBSan cases and 34 Ubuntu
backport cases passed with userspace stubs. The iavf-only allmodconfig
and allyesconfig builds passed with GCC 13.4, W=1 and -Werror for the
changed C files. On hardware, the Ubuntu backport recovered carrier
and IPv6 after a one-shot post-reset Admin Queue initialization failure
with IFF_UP preserved. The baseline had no carrier throughout the
30-second observation. Ordinary ring-resize resets passed on both.
This A/B exercised the original failure. The IRQ and MAC send
failures were tested with stubs. The native v4 kernel was neither
fully relinked nor booted.

https://github.com/alopintsev/iavf-recovery/tree/main/patches/v4
https://github.com/alopintsev/iavf-recovery/blob/main/docs/validation-v4.md

Developed with AI assistance (Codex).

Alexander
