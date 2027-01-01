Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B0F606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 03:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pjoPII7j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPpf4Zrx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 369AA80B83;
	Fri,  1 Jan 2027 03:25:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HUCW5REEKtvb; Fri,  1 Jan 2027 03:25:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9F94880BA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798773958;
	b=eg1+TU+r6FfG00yCQdC+qdrrW5vwG9Ohi4zMozL+cbIQ+jwz0UGSA8eXOdYpUIvfal8e
	 nDLMvYl+3n2RAFXRuqImIvMZe5wHmyxD3xXFEDliuXG1Na9GgzjzZMycSM56wp6iKK2Oq
	 QSKYaml6gMVNhK9qKmdDw5lBlhuqIX0QrjwgsF1QHJnogOucF2MWlqqQNGvKvHYFYF8qy
	 5NVtw5n4/43E3/5wuvgVzGfJNPDivWAzqNjXGQBRJUUpqvLL6jUCOi7L3/9LiIFGWIosO
	 3lCA41TsWQTRgj3qkoCtNhWYVGikgebIk1dVhbWzF4aYqTuNBTF+VYgl9yAQUAOCz3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798773958;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NXbr+1yKeeunVQjpg1c8fxfJzwAsf5vx50geR7hfjfE=;
	b=Ipu1L36VpRh+WBIhEFRJ7zeqyXAGCtTQuDEJ8fzKlcpBpRo4ThmAozWO+8KpStABzkwG
	 9rzp/rKIRah6tf9zaqz+YSNlzg6xJp0fImQQ/d7+lDOUHc89WRswX+mYOFMMGegEOqEOJ
	 JhGjdnlzgWAPoHC6jgxedDkrfgrV04IBEMYlja1eBm3DBV1ULTfCxWAQsfEX7VXtd2h4A
	 3nIBEb47MmBzQGC4okdCVPyJO3hPmEeahgjS1I3JbrikLau8QHDowoZu7K/VXz7EeDrxh
	 RVcw5GXbWwI6kbZkYyp3Qfh3wOYnJE640tV8oPR8S+Zx8z4tZZABIYajIdRvsYBoOjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798773958;
	bh=NXbr+1yKeeunVQjpg1c8fxfJzwAsf5vx50geR7hfjfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pjoPII7jDTtfYdeCEuq4QEiPdXk4n7U0bL9XfNy97j/UtGKdc8bnOXDmFjHgI4Q0Z
	 Y9EcxXngFFtGILCTyB51P01jEtZV5Oi7t9tPE+gntPVM+Uxlkx8i0Kd7Od0XCyfnex
	 Xwusq71T0weTfgVrmTuytu0luqf5xOMNLMM0n0LHpYEiysaNBJinsIyPa5d4kC3AjV
	 BBSzv2ugr9JaWSRI38PcKcl2sPmjP7+Fy5sYM87vsczzD5PBkXrXWxfrOMNcTZsXPj
	 R3gnmTLSuBYbgsIe1wh2/WZjhrpCQf6hNOjskxeZS6fVaZvvI/FbmowpT/eR95gBxx
	 lMgTkHtTNEZKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F94880BA8;
	Fri,  1 Jan 2027 03:25:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F9E71184
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 711E7400E2
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dLR0bKacTGLQ for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 03:25:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B10C14007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TPpf4Zrx
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B10C14007C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:56 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38d03109f4cso1818027eec.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 19:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798773955; x=1799378755; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NXbr+1yKeeunVQjpg1c8fxfJzwAsf5vx50geR7hfjfE=;
 b=TPpf4ZrxPByKiYdr+50FfrBdZbkrWgX0aWqAyYewHzJT/xOCLojl/TvzVH5Lf0sn5m
 FUJFG8hVu/hoF8dLpYLbOcTdB0Et/UX8K45cudlrx9xrnqnxewNvvr1IoipUkXoPeS+4
 oLTuALhZMKdSHT8q/vl7mSOQuWIzC2yvBHX5sTAl09m8rolsWBS6m+YHfbo1sYpGkMYP
 C27qL61J++ZHtQH5KuMIt9hXdJZFLANYTIT92l0GkxkaQsJ2FYg546LQfmGATOrF8u9a
 4829jou8s72ls5vC7OYg0IRYSzM3+tnxR3YHRSgd4eiraXdZQ7AqSzEXXMkniP0AM+CR
 rZBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798773955; x=1799378755;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NXbr+1yKeeunVQjpg1c8fxfJzwAsf5vx50geR7hfjfE=;
 b=EjDAlpB/OJ/zh8g/6mpuBwLRWVdK2UabMZlyPjImg7JAUpWdNCF46+w8dlFkbKcl/4
 BaAjqV+8NFxh8xSzEemQ/KVWx15u1lnDj/EI3/DR786onxxM5xlQQpUuVJkvybtOnpd8
 DN/RPrQFlUCew7MbymNuk5vqvW7qslD1besC/c74+kMXN0KZcgjOx8PuP7KUIy6aLIre
 AT/IPhR7JQIiF+t/jnKxxQzVpn7Zs4kqY6K6TLjvJxVXCbBS8s5X6PVRZ7A+vV94UT6e
 KGqdvwbBerST1Kgyl8BcV29zXfEj+VbaEKfuvN9doeV+TS5cNm/yWjCGQlCxXf0Sznwb
 q7Ag==
X-Forwarded-Encrypted: i=1;
 AL+hErEryDKvnl3d47xM7Y/ybeLOXrMEu8/ObpIOmHczNRVbRQTqudIqCRpFgp0dqKO1mOcsj53aBzpOmkPF2ZhHT6o=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHQr2qxu/EQyzNnkt+Sn+fQeXgdm4gt/DgSmgJwbjmbr8oiKH2r
 B44j6F4uFRhsVlhlc6rIE755NHK2QFREtTGUqNiqrl+uiPzc91pm1AqQ
X-Gm-Gg: AZFdTZevxXKkOW9li/aaoJ6hJIZ+8JZKdwmNbEi4CDNupklE9bROlWTJQnKrFGxU+gE
 jwf9J6138FFTwqIiyGF1viAEJwI6r8tDWJ3OqTcGSv2lMLSXarj4bvJdrmbP7CoRy/3IK02nlSi
 MI+s6Jq2ejTZZ0IABHNKhOQ/4YLb2r+Fw5U2XlTxjkX4k4B3UTEwX+3m6Loq2cp2WShFl7aP3hf
 n4U4mvm4O9uCSEJZ5BS4FyddZp6V5SqhXOdVExNnQUj/MxijEJgkgh1nmBsUMsOxBF5SwW4hSy6
 NgR5KAlkCsoHba9dBzy0cJ4m/xsYaDoBxcDhAajF2CXlw/ooYCbhsmvyeTORWZHx8er16SRxk7u
 HMLrgKuVP9rzSAXb1rwE9sowhUkDIcs5sTTO33svth7bwi48/XBl38aCew5FPpTrk9ZlPe3cWm7
 rlc8sXOaH1O3Yz63Ty6hKIWXpgQdumLJI6gu+qZ8FZA2oVPCTZsc7WaI7KQ/IinIxkeD+g9CuNm
 DOt9fVgqyLbOtKoeAVyGyRw5eeL1jNDrnBirv0tL+pnnuEg6EFUA4AHsSwxbcvZoHw0SyqZq9zw
 6M6OL+StX+6y2Ld/QiBcLh1LununIriWycQaKKRJPeTF5ccpZA/0v+Ff4vxOkAtr7slDcpgHD0A
 PWLdPMII3N3pOFCAkNn6J1LtB8QHmpYeJfzaoQv1KbFEUGaJCN3UTghHrDLYmhIQdU0+B0H4ixN
 muda9iCqFZYBzl4G83x3g=
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id
 5a478bee46e88-38b182e03c7mr42390937eec.19.1798773955271; 
 Thu, 31 Dec 2026 19:25:55 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.51
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 31 Dec 2026 19:25:54 -0800 (PST)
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
Subject: [PATCH net 3/4] igc: convert RX hardware timestamps in NAPI to fix
 UAF and pointer leaks
Date: Fri,  1 Jan 2027 11:24:30 +0800
Message-ID: <20270101032431.31469-4-kerneljasonxing@gmail.com>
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

Commit 069b142f5819 ("igc: Add support for PTP .getcyclesx64()") stored
a raw RX buffer pointer (ctx->rx_ts) in skb_hwtstamps(skb)->netdev_data
for deferred conversion in igc_get_tstamp() during recvmsg().

This triggers UAF in igc_construct_skb() when frames <= 256 bytes take
no page reference before igc_put_rx_buffer() recycles or frees the DMA
page, and in igc_construct_skb_zc() right before xsk_buff_free() releases
the XSK buffer. It also leaks the raw kernel pointer to userspace on
paths reading skb_hwtstamps(skb)->hwtstamp directly (such as TCP,
AF_PACKET, BPF, or !CONFIG_NET_RX_BUSY_POLL).

Convert rx_ts->timer0 and rx_ts->timer1 in NAPI into hwtstamp and hwcycles.

Remove igc_get_tstamp() callback.

Fixes: 069b142f5819 ("igc: Add support for PTP .getcyclesx64()")
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 42 ++++++++---------------
 1 file changed, 15 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index a3b153bbb081..beed42ee0bd5 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -1962,6 +1962,19 @@ static void igc_add_rx_frag(struct igc_ring *rx_ring,
 	igc_rx_buffer_flip(rx_buffer, truesize);
 }
 
+static void igc_ptp_rx_hwtstamp(struct igc_adapter *adapter,
+				struct igc_inline_rx_tstamps *rx_ts,
+				struct sk_buff *skb)
+{
+	if (!rx_ts)
+		return;
+
+	skb_hwtstamps(skb)->hwtstamp =
+		igc_ptp_rx_pktstamp(adapter, rx_ts->timer0);
+	skb_hwtstamp_cycles_set(skb,
+				igc_ptp_rx_pktstamp(adapter, rx_ts->timer1));
+}
+
 static struct sk_buff *igc_build_skb(struct igc_ring *rx_ring,
 				     struct igc_rx_buffer *rx_buffer,
 				     struct xdp_buff *xdp)
@@ -2010,10 +2023,7 @@ static struct sk_buff *igc_construct_skb(struct igc_ring *rx_ring,
 	if (unlikely(!skb))
 		return NULL;
 
-	if (ctx->rx_ts) {
-		skb_shinfo(skb)->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
-		skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
-	}
+	igc_ptp_rx_hwtstamp(rx_ring->q_vector->adapter, ctx->rx_ts, skb);
 
 	/* Determine available headroom for copy */
 	headlen = size;
@@ -2756,10 +2766,7 @@ static struct sk_buff *igc_construct_skb_zc(struct igc_ring *ring,
 		__skb_pull(skb, metasize);
 	}
 
-	if (ctx->rx_ts) {
-		skb_shinfo(skb)->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
-		skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
-	}
+	igc_ptp_rx_hwtstamp(ring->q_vector->adapter, ctx->rx_ts, skb);
 
 	return skb;
 }
@@ -6960,24 +6967,6 @@ int igc_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
 	return 0;
 }
 
-static ktime_t igc_get_tstamp(struct net_device *dev,
-			      const struct skb_shared_hwtstamps *hwtstamps,
-			      bool cycles)
-{
-	struct igc_adapter *adapter = netdev_priv(dev);
-	struct igc_inline_rx_tstamps *tstamp;
-	ktime_t timestamp;
-
-	tstamp = hwtstamps->netdev_data;
-
-	if (cycles)
-		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer1);
-	else
-		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer0);
-
-	return timestamp;
-}
-
 static const struct net_device_ops igc_netdev_ops = {
 	.ndo_open		= igc_open,
 	.ndo_stop		= igc_close,
@@ -6994,7 +6983,6 @@ static const struct net_device_ops igc_netdev_ops = {
 	.ndo_bpf		= igc_bpf,
 	.ndo_xdp_xmit		= igc_xdp_xmit,
 	.ndo_xsk_wakeup		= igc_xsk_wakeup,
-	.ndo_get_tstamp		= igc_get_tstamp,
 	.ndo_hwtstamp_get	= igc_ptp_hwtstamp_get,
 	.ndo_hwtstamp_set	= igc_ptp_hwtstamp_set,
 };
-- 
2.43.7

