Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AD9606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 03:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZnqAhEKt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjaTOXbn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75C8A80B99;
	Fri,  1 Jan 2027 03:25:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bIgFQ6eztL2q; Fri,  1 Jan 2027 03:25:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D2BB480B9A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798773954;
	b=G31GM6r+COUal9/tC036T2bHjVeN37v16AUWwN25TMYw9uYTbGFBPQqnQIS+dRmzxUwP
	 RMKifaEO+rfU+K755hG7CvTgTCZZgaf8N2VfKA5x5WpDcJplUSAWMLqCmepM9dN838giG
	 JY6HB1D8WC5fpDtB/9UUdytUVsJYBuzY1JpA8hEAGWHrOSOXzLTL8QIR9Ja01CcJc0hY/
	 ftyCv1T4yluYycAWAs8TO5ZHnA+v5WMw3oqjygMDut+IhePKWPimwIK/rKUSBtgFzBj/O
	 XLNQRTQz625anefE+XSD3UrRGWvfOnbZEDTi0SZ4leGUimTHV3FysolTobBsaEe6HJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798773954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ANZ3aChw1D/tJTXqUr12WvaOvMjT3h0YlhgR94r2kg0=;
	b=jfAlXaOAw+xo2ZGn+NYYW9qq2BtQFHrKCRz/zB76zGMSJOVS+lc3CwSBpHRoSKL72Q3e
	 BWLsTENADoESCgdbapmfiPRs+lul426zXFscAfY57arRSM1wu4w/bKIC8aSWv4MKiDRme
	 r8npjsRSny6RoTzLSSb97w5Fbyik6A+pZwd5ULroSzMNqJX9Uy816X9MWfRuteym2Fx+6
	 2ZRWt0d+qzmDasIfIJiSQKbMXlHCzgFx7CqKp9duuSrtqQO76NloZAX5nu2UszY8FLG4b
	 vG2ZXx7NmtCXZHWgloGNk00cajMWF/DH3QyqTA9bKoz/9SrDAWbN2hbLgv9K+eMzTpA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798773954;
	bh=ANZ3aChw1D/tJTXqUr12WvaOvMjT3h0YlhgR94r2kg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZnqAhEKt8lOCG8kLrMTsK0QWrxUgMikgTl8FLPYNTCdUjwZQkRRZho4YpvhWVgNbC
	 7WGmhMP0FUiaoCh4HYk1e0mo5Qs4cEHStZ454Q1B6eTdVAM13Q4O2WrfLoUq1kByed
	 QjvwF97UmFOuh7cMEwxCxe9cyui1G8nLy6l/ylVLWsDAkIh4HcKgmLFRKpcv42/NXX
	 Fxa4m7AJhHlzVZnkyeNuzu/20puj6VYnbYqwu9ViRvnG4UKbVUj9HoMti/uMYbByUs
	 0azHMHi+tKR/GXZMN08ifOa/cG9lHdCnJ5j+jxWp8vL70CuV1c13CEx6I2FYnbsnrf
	 AESt5g3df1eTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2BB480B9A;
	Fri,  1 Jan 2027 03:25:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2354476B
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 14C9C405DC
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YldofgiLYRHV for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 03:25:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 66A8A405D9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=BjaTOXbn
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com
 [IPv6:2607:f8b0:4864:20::122f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66A8A405D9
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:51 +0000 (UTC)
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso17185380c88.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 19:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798773951; x=1799378751; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ANZ3aChw1D/tJTXqUr12WvaOvMjT3h0YlhgR94r2kg0=;
 b=BjaTOXbnyeODqH7XdNsMqP9YMFo6FZCrPW3ZeSKrtxDwgnS42nG93Yd3ri1tTnrf8Z
 0L2z9z1uBK9ct0u/scssu45N3VDZx9ZVWfCwclN3iFrBEf/lrjGZ/Lmmmy6Rkt+IeEFA
 5dEaW2fsnvDTRxd6e+wAVKwvGuPs1XQUT+wZgihj/hTsfdUk5Lj6DWpmvawL8XGLo3Sy
 hs8Qtx6yv3aYHQMS4dmGhkJfgRVQG6sGFOp/8QRfTVUaciv5SHGaxJj69eTAwY6/PFhD
 Qp1UmFwoKZZ3wWNrIDZ7lbD7Vfr9tBqxIfI2fItfu6YZVPUnh4Mji1M/kqmWyX56B5F6
 P38g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798773951; x=1799378751;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ANZ3aChw1D/tJTXqUr12WvaOvMjT3h0YlhgR94r2kg0=;
 b=uMenDTfNDLBN6zHr8THzFFtdBHVou3GM0MITr7fnB8FPAW44Jejt+ES8TREXsScUdH
 TQnbHJO00yRkG6im5svVvgm9oPNAlKDpUMCwTxQBtSTyTrSGEJ8EJ8hR/eYk0xh3Z4wU
 Fgi1AO9UG9d15hNRrldgNn5iy0MJMF4XXebi4j36nKepCnwZFotiW2YJPrSUjblt3y1c
 vMf+a4/fZKSltKwAnkgSeru/fmc5V0fftfCPgt4KohMQyFEcOqLX8dGAZa9a/6D+o5M2
 mcw23CqeHc7sNx8FWzkpSbXgKXlp735CfCMNJfaxL3xiHQEkwLh4QrXyyp41+Yr3iCqu
 SwGw==
X-Forwarded-Encrypted: i=1;
 AL+hErGcNayukVgHGL/1rLzUAa5DVdlP4f56oS1KEHD48FzuzG/MPR4g7LQNpzkIlqMjBr77wGy8PS2YGgwhoBpOc4c=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEWVPDoUxNcnq3JpnmYzIWxlnc73MnPWySUZ5H9l2gZ1RBhVp/C
 KRUfB6k8Ybd2dntkNnOjHg2CPhJUCpRb/EomnWKWd/uW1KXq5oaaWl8w
X-Gm-Gg: AZFdTZc+z1AOkA7rRmFLdq7108WeCRM/9zgyHOH+i0A0WD1mkip4jUHRdsmROfyejlH
 fk80vjgvR0AStSf8EZO3FQs0FyIJepRsoWHJ82LV+uOIYsDVX0nW1AwPABZ97Wq5CHu4Y+yZNJm
 1EvoWuR8IZpG7m4mmzJRPZI4nnBzXvAQlHl/OfJLwokYBzdLr4djmD2ve4laHy6tIvqa1oTmGR+
 tVOeojIxKdbvJxM1kI8t3GMJj9dIs0ZzepmTI+5AH5f05+3iS28pLsXo0iGYRDGaggqzAi5sR6W
 B/vuO9YC1ejU+bRKQRVEy9ThzrpVTzMAq2PtKVeC0/FamO3Jh/AEBOZs+tGdj92AT60jU4uVNxJ
 ay/j+usB5rDff0yVaeYLhEmAWHBe90keYLYKKu1l/NV0CIlkBQiNwBwNLfqEteTFuS2OHJ0PQnM
 1GZumZ5nsWXODhxfh5a0hZ31YovI39b7AL745sMEsqbYquvuwoyPENe7AK/FDuygzmA98keQ8xn
 DgrIrDz2BJBqu1R9VcIbYSEh9+VO+kUZz6DKA7zR6nSeqblALxH8LsX/9/GxeZSKUbIi1aVY1hi
 pVWo7JAETJfhcXeV1GyNh82OCicWcgDytOXynvQXpyM/5MQuiRXnO3UXqhgz8TqWGz6DxmhRaEw
 BSIfODnrZGuyaiGFmrpklJaTVVDH1FGUsH65smiPlkUDRhtTKHq4aAS0hTGLbBkP+KJMncRKUW9
 Ro27Ldfh0ScLehk4tIXWniu2HvQ5EiE2CeJ2VeoShs
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id
 a92af1059eb24-1ddcca0faaemr9955765c88.21.1798773950920; 
 Thu, 31 Dec 2026 19:25:50 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 31 Dec 2026 19:25:50 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com,
 dima.ruinskiy@intel.com, kuniyu@google.com, richardcochran@gmail.com,
 gerhard@engleder-embedded.com
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 2/4] tsnep: convert RX hardware timestamps in NAPI instead
 of netdev_data
Date: Fri,  1 Jan 2027 11:24:29 +0800
Message-ID: <20270101032431.31469-3-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270101032431.31469-1-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0abb62b68252 ("tsnep: Add free running cycle counter support")
stored a pointer into skb->head (hwtstamps->netdev_data = rx_inline) in
tsnep_build_skb() for deferred lookup in tsnep_netdev_get_tstamp().

If pskb_expand_head() reallocates skb->head before recvmsg(), the old
skb->head is freed via skb_free_head() while skb_shared_info is copied
verbatim, leaving netdev_data dangling. Paths reading
skb_hwtstamps(skb)->hwtstamp directly (TCP, AF_PACKET, BPF, or
!CONFIG_NET_RX_BUSY_POLL) also leak the raw kernel pointer to userspace.

Populate hwtstamp and hwcycles directly in NAPI to avoid socket layer
calling the driver callback.

Remove tsnep_netdev_get_tstamp() callback.

Fixes: 0abb62b68252 ("tsnep: Add free running cycle counter support")
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 23 ++++------------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..7cf46c426e15 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -1397,10 +1397,11 @@ static struct sk_buff *tsnep_build_skb(struct tsnep_rx *rx, struct page *page,
 			(struct tsnep_rx_inline *)(page_address(page) +
 						   TSNEP_RX_OFFSET);
 
-		skb_shinfo(skb)->tx_flags |=
-			SKBTX_HW_TSTAMP_NETDEV;
 		memset(hwtstamps, 0, sizeof(*hwtstamps));
-		hwtstamps->netdev_data = rx_inline;
+		hwtstamps->hwtstamp =
+			ns_to_ktime(__le64_to_cpu(rx_inline->timestamp));
+		skb_hwtstamp_cycles_set(skb,
+					ns_to_ktime(__le64_to_cpu(rx_inline->counter)));
 	}
 
 	skb_record_rx_queue(skb, rx->queue_index);
@@ -2271,21 +2272,6 @@ static int tsnep_netdev_set_features(struct net_device *netdev,
 	return retval;
 }
 
-static ktime_t tsnep_netdev_get_tstamp(struct net_device *netdev,
-				       const struct skb_shared_hwtstamps *hwtstamps,
-				       bool cycles)
-{
-	struct tsnep_rx_inline *rx_inline = hwtstamps->netdev_data;
-	u64 timestamp;
-
-	if (cycles)
-		timestamp = __le64_to_cpu(rx_inline->counter);
-	else
-		timestamp = __le64_to_cpu(rx_inline->timestamp);
-
-	return ns_to_ktime(timestamp);
-}
-
 static int tsnep_netdev_bpf(struct net_device *dev, struct netdev_bpf *bpf)
 {
 	struct tsnep_adapter *adapter = netdev_priv(dev);
@@ -2377,7 +2363,6 @@ static const struct net_device_ops tsnep_netdev_ops = {
 	.ndo_get_stats64 = tsnep_netdev_get_stats64,
 	.ndo_set_mac_address = tsnep_netdev_set_mac_address,
 	.ndo_set_features = tsnep_netdev_set_features,
-	.ndo_get_tstamp = tsnep_netdev_get_tstamp,
 	.ndo_setup_tc = tsnep_tc_setup,
 	.ndo_bpf = tsnep_netdev_bpf,
 	.ndo_xdp_xmit = tsnep_netdev_xdp_xmit,
-- 
2.43.7

