Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B4C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 02:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gzp9AsNk;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PEymAsT5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8105A606EF;
	Sat, 12 Dec 2026 02:40:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PCvaqrhLfdo6; Sat, 12 Dec 2026 02:40:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B470160709
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797043249;
	b=EtTQxTai9pgFtfTgt5LuH3s4E5zakYjFEuhP7zI/xtJh89ybZpEmK0MdPjkRKtX3s7Q4
	 l1ZUjHlNlMk4NyhoCZpb4qBMO6fo5aXY1Seig5u/bcoUEUlSaUDvrXGJDqJQrWsfsmmqi
	 Wfw/0YAB+jgSOP+RtHhpz3x/wFUzgfDBvO5peQf+ZpF3V6mT0+wuSlEo46AJ6tWlD5yuy
	 WVIWZlG+9ImPZV2CwrEyoULTYPJJPL0bE+pDmLo11cXK0sINchXzj4SXXyAeEnYaBU6NW
	 zYb2i13Zg8DgFoNnvxiMkqHfoIkub8I0hKdN8oVOy5419Q6b4ia+5I9MJroKpV47F/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797043249;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=buKD3H4qQeBJdPk+OwaO3mjLW8Awg1toeYpnfLmIML0=;
	b=R3brPPiaT1Mu/8jtT7LEiSAKcDzd92Szr8F+yuhIuRnsac13FHw2MJ/aB7bGuQxmsCXo
	 qyowZrho4x6eA0950fZaWTDjrzC3q9ocHf1NCO8XtMjPZu1nVe/EkXNUu/TUA63QRvOUn
	 H3yzuHuXW89gK6kubQrp8bCKEpRsiHTpItBycQN6oCwdRUGjSE9o28lnUdNpjUOUbeih5
	 c2LvpSAww6TvSafoZ/cx+mgVU3wHYvvggACJpKSFeqyfG5/RIwXGnR2rTtITRoT9gLHci
	 UCL9wpuzElhuF2bdON7t0oLebfoh/GA4vb8iK8ffx1Ajn75/POaEWk2QnvxrSXFYPZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797043249;
	bh=buKD3H4qQeBJdPk+OwaO3mjLW8Awg1toeYpnfLmIML0=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gzp9AsNk5bEAbjV3pQVWqONAPdQafc0aD4Nu/ch9XK4rXhbYLDm+Mdw5N2Huikxn9
	 fSNqTrQKWd/ssW8KnyQc6S6mxlXj+MT0i013EvZswQWD9R2QH/KkwQrUvICUerThxw
	 NjnowbHnkvTJNSkI/mf8sYXem/OUOREozNO2nzSf35jX53MD6LRsOCiefudSOqUhrj
	 j0uYn1xq6C7W2Q+o7P5SE5Lu6BOjVFfYrSfF7PUxvTm5tOCrMRWIlRZKlQIHw2cYZV
	 /jyY/C1yzvjiycPBrQv7NK0BxgX10pdc1Qugo80lIGutc+wDiaiLoEoGeVNXyXbwHb
	 fvQp1ePaHH0Pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B470160709;
	Sat, 12 Dec 2026 02:40:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F35D6F3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8FF9400A0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M9PcgvfeLIYg for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 02:40:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 189AC4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com;
 envelope-from=3lbqcawykd2gqatoeamuumrk.iusotzkr-coxkj-rgtroyzy.uyauyr.uxm@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=PEymAsT5
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com
 [IPv6:2607:f8b0:4864:20::1045])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 189AC4007C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:46 +0000 (UTC)
Received: by mail-pj1-x1045.google.com with SMTP id
 98e67ed59e1d1-3b456fee3b2so1386679a91.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797043246; x=1797648046; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=buKD3H4qQeBJdPk+OwaO3mjLW8Awg1toeYpnfLmIML0=;
 b=PEymAsT59MNUY2kyvidvtDztqsrE8LZdNtuN1QgQ8sK4xna+dljnjSpqlOatfLeV4Y
 /ETZrtsvBORD11+lbu7H63M2l0Mvy9hKl1WQjP34BvpPI6iN3pmkxCUM/5ZF8uq9L2WA
 g88If9u8On2Yr1a6qGgkrJHg0rEZ+0rYMMIF7US3oPTMrIjXSgq5w/wTIPfXXD0EKfYw
 7AV8SvEoPlLTBhgfyWN92FfDi5zXnw2m6FKDQ77K0y5EahCf9EaowRaWFmbbRKTBdSgq
 +D36bfEAXwDXeNCYffbYEGJ4lcabqbjHonVXOIZQ86BKTXycYCBX188dmT+2Kfs/204L
 bUMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797043246; x=1797648046;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=buKD3H4qQeBJdPk+OwaO3mjLW8Awg1toeYpnfLmIML0=;
 b=m5H7FMzJ4qaxj7U+0gO3FdKo3SGsQPzhjF59vicCtYpN9bUBYiHuBUm1OdiA7js/gj
 IOQKEI4mSbipZCEUhZpc34HYdWSc9vFt2fYdTjJv8rMCiA4K3PfClt2SKGr9DYZOiXg8
 znrYjnPrEqJ/xJ95ERVBzOapjl0s8L4qvaLPEmkDL5XwZRoSa+MmywYLG8tOebmj1oRX
 Z54jcHfnsDX42yay35nfE+78QmZklkAT3onK3XjYmopRNg2gZwIZN+DIEmH7lc8ru/nT
 +l5wqtCrWma2eao7JaAOJ1J6ljLj/NftGsYt2eo9CiIFEuhfJHbZ/kmjZN8E8RmeylzU
 r7pQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGlCZopkt2e+JhjawQaNz9feiqu/hBo6+Q0KSr0+v5tgt0AKlnPhdToVZW6w1RHYakktEqa7SAWLUjQ86lIbsI=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHyWJmuVzSKrU2GkQtPzjdPRfzmOjeQaz3uOyNsrtrKvxHUYaMQ
 a6BA2Ntr0y34n2g0x4+qLPtEH7eUoq9ljf1+E/zzKArP6cQw9yvgGhwGBdAk70QG3exYeuiiPN0
 OeS97xw==
X-Received: from plbmt8.prod.google.com ([2002:a17:903:b08:b0:2ef:deb6:1cc5])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1e41:b0:3ac:aa8d:19eb
 with SMTP id 98e67ed59e1d1-3b8e03f7839mr371703a91.3.1797043245853; Fri, 11
 Dec 2026 18:40:45 -0800 (PST)
Date: Sat, 12 Dec 2026 11:40:29 +0900
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212024044.658783-1-kuniyu@google.com>
Subject: [PATCH v3 iwl-net 0/2] idpf: Fix Rx header split overflow edge cases.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Madhu Chittim <madhu.chittim@intel.com>,
 Phani Burra <phani.r.burra@intel.com>, 
 Sridhar Samudrala <sridhar.samudrala@intel.com>,
 Brian Vazquez <brianvv@google.com>, 
 David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs on the splitq Rx header split overflow
(!hdr_len) path in idpf.

Patch 1 skips the header buffer overflow path when pkt_len is 0
so an empty descriptor is not recycled twice.

Patch 2 pulls the IP and TCP headers (including TCP options) in
idpf_rx_rsc() before accessing ip_hdr(), ipv6_hdr(), and tcp_hdr(),
and computes rsc_segments from the TCP payload length rather than
skb->data_len.


Changes:
  v3:
    * Patch 1: Check pkt_len after !xdp->data

  v2: https://lore.kernel.org/intel-wired-lan/20261207025251.1774574-1-kuniyu@google.com/
    * Patch 1: Avoid incrementing hsplit_buf_ovf when pkt_len is 0

  v1: https://lore.kernel.org/intel-wired-lan/20261205124319.2264197-1-kuniyu@google.com/


Kuniyuki Iwashima (2):
  idpf: Avoid double recycle on empty packet in idpf_rx_hsplit_wa().
  idpf: Linearise headers and fix segments calculation in idpf_rx_rsc().

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 39 ++++++++++++---------
 1 file changed, 23 insertions(+), 16 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

