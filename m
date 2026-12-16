Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CAD60A3839
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IJWUGswS;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hbb18uQR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49F2540AC6;
	Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B67yS6qrZntC; Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5992940EE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416624;
	b=NLKd25dRT4Myxxan9PXeMUSFhA02ogWFXVHcuLWR6eYU6Ed+BztmMIkjBj3bGzp73LH7
	 0JvFaQFLfvTFnbYUh4qQBnaEsWx/HKKWmYRcvZTkZgDcZy4pb4vg8AwOiws02B76Hx6ea
	 lQK6SnZa/41ivNQCEWbzUiOUua5KkG9ihhhGNSv3PImoxqwOFKxAUXcp6OiKeO8wuUu1S
	 CHUARZAZLx0tq0cjKvRswK7HnaSqKTPtvhKSwDqyqBLmSxTjRASvrXRh9YeAK6hmRVnVg
	 JqZRmAA/fAQku5+teG66G88iWY2YNa5k32IO399nL/7vtoJbhTKGLXgFASvAq4DC7jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416624;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
	b=P/YeiN7/Rw0n2+9cWBTXxP364saZWyeib+KLu4gIj/BUgTHAfPenp+SaHe+pOAItZ9j1
	 rjh1EQUTwv0vWBfV66pXxE4cYabHF9d28ZMAvoTc0MPPt92NBTaP2/5rblLnn+PuaPqbO
	 WtInUjjEfVbG0r28XVJgCHUQttiltG9Wokc2TqnhD9UGfyFMhKeTdL+58s7GDCgEb61ZF
	 Rn5t9RZiOdQ5/W0N6N1ScRA+8J25vhDsdhY68Zd76m4ogWsSG4+8S7HP3GE8VPjvipiOa
	 Z0QOZdAEVhkmIKLMPdEW19DPi4oFt4zw5t+a/Qw+6HDdKr/gX60GUlSF9XbORnxMCnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416624;
	bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IJWUGswSsRIBUSIZ35jBozy6RsFR1N9/bwdxXos+8MwutL2dZQNodH/1ZWEu9YG91
	 ePmVWsngRxAKfpkMX0oLHSvDqgZOYvgV17of+NzYATouAOYMo0Ujo3tkviJdDCyMLT
	 CfnXfPk1Bahl8LG0m+8h03Hn54alEsIZ522xxhIHGSY9H8A0xWUg1jNSRSCHAwBwAV
	 PfJT0LisQkaui2O5rIwms3Nv5OgAI+6HJvFxVd4/ucZQfnWDxCmbRqtrj44KvraFF+
	 CaAyShVaoFXs6fxZj7gBLGh0dI1236gNkhVlKfkMiUBYpPjCHwmONElzTk+v8+6nKn
	 fQnwwDvLQ+J7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5992940EE6;
	Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E8B3111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2FF3D400F1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ColFoy2fFvWS for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6451F40103
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f48"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f48; helo=mail-qv1-xf48.google.com;
 envelope-from=3q2yiawukd2istanigoogle.comintel-wired-lanlists.osuosl.org@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=Hbb18uQR
Received: from mail-qv1-xf48.google.com (mail-qv1-xf48.google.com
 [IPv6:2607:f8b0:4864:20::f48])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6451F40103
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:41 +0000 (UTC)
Received: by mail-qv1-xf48.google.com with SMTP id
 6a1803df08f44-923c287b30eso31822116d6.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416620; x=1798021420; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
 b=Hbb18uQRuNPVKiBS917noxr+3saLWQ7DNUZWWGAciD8UzawGzedyk10JLJki856Daj
 oifHz7GF7LAs9hWCxWw9bhztB8hQb5xTW5LBcCQJhuH0HRXRqGaLVvMG/2SZvFTnT1Uv
 NReDL5puPx8tEMEwATtAmr34nWfEdn3TMqrTHnE0AZEYSUhIDnl/lNew/Lagrna+Rb7C
 4mr7VSMLK/5EJR7gbFpB2OSSR2Kvo7YEO1Fdtl9hXQT2AuJtWmnnLY7MZFaxgGbEYK11
 LqXhVRcVOeXovJvWhHgHE1sSbKJMrzIzYYs2WyH/WrMYkoCmS3sqyZsv/JqzZJQpK37/
 8uwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416620; x=1798021420;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lo1/3ll9n5tHZef6Z0mEa21MDW/1/MXJ/ahhWQzcPUE=;
 b=J3XzYGgNza7+Tfh0OXo+LrDNQ9lxTc4BqmZrE5EaAlyc0XmMVTAJ971vmdaEXRm61D
 6IHUjOb3oKtecB/QkjlkSFGtijH5bCPDl9NLBVzaD5YtuaafPo9YcBDosCZ8sYGaREaZ
 BdBb5hJoKpU9elSgjO6gStBgk+Y0Cd8xoLVQMmFGC4y7Il60ubfLWNl2jMoTUvEnIG3l
 aQpJneqiXygDPkJg0JZbrRwOeOtZkjEjGZrZJtVWg4AsjwVxNkb70fRS6U/Ak+Dy0d9T
 ilQiZEyGaMuWAWz6G2yzqhSTyBUpvRGXzHe7ejN0szJ0lvOPXy84IZQDYbtBKqreAHRh
 lrXw==
X-Forwarded-Encrypted: i=1;
 AL+hErG6TQXuhpBZ9Cs/j50c18YrgjqhAliOxb96L1rB/CWFl3RPEnjJCuKCDsziDhyOWJDSNO02xgy8kM4Lsb5KJZY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHSz8mrGjVdYr+AWF/gUeHhPM9usXPygrjhZBQJPTu8NyuraMc6
 dWw1zUWHQ8OmPfuV6W8dp3z/a9ySXhyd0o5aDzF28JTAAY2mHwOVOhcG0O/jFZSS0Odcp4LpY5u
 eXg==
X-Received: from qvbbp16.prod.google.com ([2002:a05:6214:7f0:b0:924:260d:e30d])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:19c3:b0:921:db29:ff0a
 with SMTP id 6a1803df08f44-92436682401mr34722676d6.13.1797416619683; Wed, 16
 Dec 2026 02:23:39 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:18 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-2-stani@google.com>
Subject: [PATCH iwl-next v2 01/14] libie: wipe copied small send buffers on
 release
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libie_ctlq_xn_send() copies the messages that fit in LIBIE_CP_TX_COPYBREAK
bytes into a DMA buffer of their transaction, which is reused for later
messages but never cleared. The messages can hold secrets, e.g. the PSP
TX keys that idpf inserts into the SADB of the device.

Wipe the copy once the message was sent, when its send queue entry is
cleaned, and when it couldn't be sent. The transaction can be reused as
soon as that entry is cleared, see libie_ctlq_xn_pop_free(): order the
wipe before it with smp_wmb(), paired with smp_acquire__after_ctrl_dep()
after the check of the entry, so that the wipe can't overwrite the next
message on weakly ordered architectures.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/libie/controlq.c | 28 ++++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/libie/controlq.c b/drivers/net/ethernet/intel/libie/controlq.c
index 6214fc036ce5..c31d3c9e792a 100644
--- a/drivers/net/ethernet/intel/libie/controlq.c
+++ b/drivers/net/ethernet/intel/libie/controlq.c
@@ -694,9 +694,16 @@ libie_ctlq_xn_pop_free(struct libie_ctlq_xn_manager *xnm)
 		 * address is dirty in any way, reuse is already safe.
 		 */
 		if (xn->tx_msg &&
-		    data_race(xn->tx_msg->send_mem.pa) == xn->small_dma_mem.pa)
+		    /* READ_ONCE() for the control dependency below */
+		    data_race(READ_ONCE(xn->tx_msg->send_mem.pa)) ==
+		    xn->small_dma_mem.pa)
 			continue;
 
+		/* The small buffer is wiped before the message is cleared,
+		 * pairs with the smp_wmb() of libie_ctlq_xn_rel_tx_buf()
+		 */
+		smp_acquire__after_ctrl_dep();
+
 		clear_bit(free_idx, xnm->free_xns_bm);
 
 		return xn;
@@ -998,6 +1005,8 @@ int libie_ctlq_xn_process_send(struct libie_ctlq_xn_send_params *params,
 		if (!libie_ctlq_send_desc_avail(ctlq)) {
 			if (!libie_cp_can_send_onstack(buf_len))
 				libie_cp_unmap_dma_mem(dev, dma_mem);
+			else
+				memzero_explicit(dma_mem->va, buf_len);
 
 			return -EBUSY;
 		}
@@ -1132,10 +1141,21 @@ static void libie_ctlq_xn_rel_tx_buf(const void *ctx,
 {
 	const struct libie_ctlq_xn_rel_tx_ctx *rel_ctx = ctx;
 
-	if (!libie_cp_can_send_onstack(dma_mem->size)) {
-		libie_cp_unmap_dma_mem(rel_ctx->dev, dma_mem);
-		rel_ctx->rel_tx_buf(dma_mem->va);
+	/* Small messages are copied into the buffer of their transaction,
+	 * which is reused: wipe the copy, the message may hold secrets, e.g.
+	 * crypto keys
+	 */
+	if (libie_cp_can_send_onstack(dma_mem->size)) {
+		memzero_explicit(dma_mem->va, dma_mem->size);
+		/* libie_ctlq_send_clean() clears the message next, which lets
+		 * libie_ctlq_xn_pop_free() reuse the buffer
+		 */
+		smp_wmb();
+		return;
 	}
+
+	libie_cp_unmap_dma_mem(rel_ctx->dev, dma_mem);
+	rel_ctx->rel_tx_buf(dma_mem->va);
 }
 
 /**
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

