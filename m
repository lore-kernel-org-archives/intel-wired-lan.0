Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D847606A322
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 12:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IKYRhzWx;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TeLlVj3L
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA0A540A18;
	Sat,  5 Dec 2026 12:43:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RDeXpskfw1uo; Sat,  5 Dec 2026 12:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 49C5940A19
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796474606;
	b=kTxSBaOSZdahs4htda0049e2JPCQ19lZILyAFpXzC1/gfCjKprAtYSbWLySb/bdbDXMX
	 mhlUtWCngkAHl6lNyoRfIn2E8F+4hM4QqZT5NlmljW9AONRe93lkMjUy7j9NF4LH7ug90
	 3RGpNySpKGLcufYH/Bzg8lV9n5V9/fs96b2Q/lhkVGBPAI3m0koIxVxoxf4VT5O/Ouvd+
	 0gLoKOVwHOCOB8zvGY+bQSG2ykBvR3Va8ZX40If1YiM03bR+SOOPR2UiIh2QHJ58DCDy0
	 p6H4Dv+HD2IzYtiWddHWDq1lZixg1aJafVeJXxc/fY2exlgreUlBodLhQKIrKO/LnDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796474606;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GmY3HGEHnMG5ldo1gbepXj1ubp+mUtzSfN5/h5qku/o=;
	b=qd1JwC7Pu0t2z+J7WK6c3ccCO3gGD5E/LOhZfZEyO5ubDi6FR1H8siZI9dr2w5BLu517
	 xwLYvQHCM3zLJ+yu9d+USilG1pOCwSlw6eFptEY+ECZZK05Uv+x1gRXy3EnKDEW9Pydlc
	 nLSZW8nyUU5le/whgjyTSOg2Rpzff8K9CBOoaPrHVvs8d/7EX5GJkzZx8LI3eXxd42QjS
	 PSc/k1IL+DmMeIvCcxgdj58Xtg1HL7lbG0oJlwxi/ueRl+jnONaVz9V5MsRu/3VUo7EcU
	 UTfh0Ut2tQewIjPvlr/lbPYVfK33zhgo+VNb/cGgfkANE4z5+pbUF9Wodo2Il98JqNA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TeLlVj3L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796474606;
	bh=GmY3HGEHnMG5ldo1gbepXj1ubp+mUtzSfN5/h5qku/o=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IKYRhzWxbU5oWrDJhFiQuhEqcjolaspd7TaEzy5lave14i5TRmTySsSyoN7k6V3Ai
	 pdCt6kiwPnesmkTK+xx40EHZzNkM/aQwKWR2pI6utKymAk4l+aFBex3S3/9njSrk7j
	 eBviAhgTzUG6rWchgGkXhFOoLiKSPGr3Y5emfaiUyqGF8uvFvJbQq2dlOX6SD9lOAA
	 q6Z40w0a+kVSFqnixzqJwIQu5rgsXeEFLpQNozuQlYvrajTCQrrLIkUdypIneH445C
	 Tqvu6RxXajTQfwoTGgKGmVRtsIo8H4Kbks4R0HBZg/i/YVGq9KVF0E8tMnIIeMfzIz
	 kJ4z52ImF0wkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49C5940A19;
	Sat,  5 Dec 2026 12:43:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AF902BD
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 08BF140A19
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Qes4Ytu0F3P for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 12:43:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D7C340A18
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1048"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com;
 envelope-from=36gyuawykd6crbupfbnvvnsl.jvtpuals-dpylk-shuspzaz.vzbvzs.vyn@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=TeLlVj3L
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5D7C340A18
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:23 +0000 (UTC)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3b40b011aa4so2727247a91.0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 04:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796474602; x=1797079402; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GmY3HGEHnMG5ldo1gbepXj1ubp+mUtzSfN5/h5qku/o=;
 b=TeLlVj3Lk+riccSGGASgVIMqHTNCIf1PCmg+ePEQ56cNgx2K+Fq97Q/72dRReSKdSY
 uUxjbaAZAmuPhHRrGC9UX7GZRT4MbBVwb2KhNUiVgyzdKT13LxtRaxYUKWUFxW5usYfZ
 vHTH9TPCjzcEP6nfWhrmelWGT5V0ve9jQlIRZkFi0ZbLCpi+5NUDPqJGS6Goft08QmyU
 EKRt4Z5T0sbW6KGnk2NbkdlSdPG3rId1PrPHKXPCYat+FpYc/nB0/S1tafiWfWI0gckC
 lN2HGjV5t7JytawJjXkZv4+Hz37cqe1VswATfZJcXhUFt4eULA6lKBQzMg3GfY4oaTno
 AGyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796474602; x=1797079402;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GmY3HGEHnMG5ldo1gbepXj1ubp+mUtzSfN5/h5qku/o=;
 b=1BAd5exbwNocpxwDWMCB0qzL7HDVi0zI31TkAoMSpTSora3EudUcad1mybnLXApfYc
 nmX1SBSSxU3Zg//m77VJlsbyTWghIkfl/wst4jGJoeSyndR+0Etz7TCoUTqI9ueTkDpd
 CIAbN+uzI5ci+W2GMmTq3r5jtTk7J4f9z6pbVrp6C8ux3UdbK43/lu8boBYTG4DeSwGJ
 4V0hxNm3KUGImPF/c339kIVwL0JkihDViy2dVVLF+zhnD7dRvZirAqfQ2Edrv4FvjwA3
 9dR9ZHQSeU0pY2WMhcagmBTDegabL4VCHYLzh57M8uzRPwAmZoW9wXkIPgaV1CeCKth6
 1Hqg==
X-Forwarded-Encrypted: i=1;
 AL+hErFV6si8ishrAhoqhfB+8j8NBsmVhF6y5bpdXttkGh3KL5AtPQ3gVhc9aDojgtBumB87YZjMpf0krHYKfYv2Vqg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFWWzlzGlKU6a8hn8xC7rVSGlWzDrlfAP2VMzFFyZrzTBUlQf3n
 h42jyitZqttY88OLqzwkOIezWzTSfcoEz9qAKiJZm0PLdoOq/mmjqvy7/28B8aqUDE5LRPBkk90
 /MWkL7Q==
X-Received: from plbjj10.prod.google.com ([2002:a17:903:48a:b0:2f0:3cba:8a51])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2286:b0:2f0:446d:30cb
 with SMTP id d9443c01a7336-2f1ba131aacmr58290135ad.15.1796474602280; Sat, 05
 Dec 2026 04:43:22 -0800 (PST)
Date: Sat,  5 Dec 2026 21:43:09 +0900
In-Reply-To: <20261205124319.2264197-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205124319.2264197-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205124319.2264197-2-kuniyu@google.com>
Subject: [PATCH v1 iwl-net 1/2] idpf: Avoid double recycle on empty packet in
 idpf_rx_hsplit_wa().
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When header split fails to separate the header (!hdr_len) and pkt_len
is 0, idpf_rx_splitq_clean() calls idpf_rx_hsplit_wa() with pkt_len == 0.

idpf_rx_hsplit_wa() invokes libeth_rx_sync_for_cpu(buf, 0), which
immediately recycles the payload netmem.  Execution then continues
to the payload label, where libeth_xdp_process_buff(xdp, rx_buf, 0)
calls libeth_rx_sync_for_cpu() and recycles the same netmem a
second time.

Let's skip idpf_rx_hsplit_wa() when pkt_len is 0 so empty descriptors
are handled once by libeth_xdp_process_buff().

Fixes: 90912f9f4f2d ("idpf: convert header split mode to libeth + napi_build_skb()")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d5..c4fc046b041a 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -3699,9 +3699,11 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 		hdr = &rx_bufq->hdr_buf[buf_id];
 
 		if (unlikely(!hdr_len && !xdp->data)) {
-			hdr_len = idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
-			/* If failed, drop both buffers by setting len to 0 */
-			pkt_len -= hdr_len ? : pkt_len;
+			if (pkt_len) {
+				hdr_len = idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
+				/* If failed, drop both buffers by setting len to 0 */
+				pkt_len -= hdr_len ? : pkt_len;
+			}
 
 			u64_stats_update_begin(&rxq->stats_sync);
 			u64_stats_inc(&rxq->q_stats.hsplit_buf_ovf);
-- 
2.56.1.915.g69d5ec7298-goog

