Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C0F606A683
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 03:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pDyEyHhk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJNYUwio
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFC71405D0;
	Fri,  1 Jan 2027 03:25:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zZR1U-V8VgNZ; Fri,  1 Jan 2027 03:25:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 13C49405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798773951;
	b=Mz7ZtQ+u878ZzxGd9D923oomu7kGpUGpJVdz5mdwzEzJCP9dcE8mhbR5YN4j4KxHazdW
	 YMKADixeQRwYNFhGTWU945e/mVbxrzUfpVQS9IL5S6JjgJjNeztEaLsmTBvqdDlqOghrw
	 HQZDZvwfUshSnDa0ZC74ymIlhx4gwDfMhM9kOUByf/VREPPmRhtLgutlvMfITfrLCs1rR
	 C+W5GIe4plDhWD2j58r1OUnXZF3VcRYbjtY9AAKhWdePj9itwd404RieOIMHVt3Kf3I/s
	 a1O6ycyymyo/VnhUjCEYizGMHlBP6l0yjviBZAr/AYbSKIJ4aGJVI/xlwkQczChDh/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798773951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bohECiEgrJgRHrgEjo8A01ufniiSvEzGxjUQ08g5BcM=;
	b=M5BBczi1ce/WHaKNXXCz3jxryWul38/f+B6LnSjdpGtdetL8rOr8LtY00ENt9DqXuTXH
	 y3lRacPy9KE3Y/zalvXJ35ohmHHfd6uYOxJycdccWAQBodsFgOPKGyR2gym2gSRzN774e
	 DE6WgY1Yt9kmuCXQZyRBxUN+tuF7hKszBxNZKpBQlTJ6+Tmrv6zvH8HgORKSpNmXU0SaR
	 Vf6lfIUflysEICLdpoz34PhMyiR1dBkEtDv5PaoSZGxI6aErssThS6Jw2ESLE3tsjXBO/
	 i8f3E/DEzsPNJsPpoh7LkmiKVwrq9YiOOqWXZME6+kMh6Y14ct4r/bAXctEEBbTV/jw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798773951;
	bh=bohECiEgrJgRHrgEjo8A01ufniiSvEzGxjUQ08g5BcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pDyEyHhkgxYLbBXHhb9/MG2Cukxdkof7s41fAb04wKqC5nDHLpJZQpxKSJjY2thIO
	 nRDKFoS1ULJMX2gIuZkFp5K8lgWEPZacvuJpnFbFTVT8wAwGGahs6edfoEhytykdkk
	 mRIOeYV4n5I9oGqaUg/o2uuk4YHckCtluuhgAOXFi9ovGcUaLvCtaEoVrmkseTPjWu
	 X3tAoy00E/bP+XZN8E2qGxDe87K8JPr2v9g8qt7FvPAhTbaog8e01CE71iO/SZudzA
	 oNIpn/9/KGJgGDUl2ySGrYk4v2uCLqOcWOMeiatlYSP8Ng0J75TseduHdqf/kXhptu
	 r9Na6AmJtCmxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13C49405D7;
	Fri,  1 Jan 2027 03:25:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BE9061184
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B028E400E2
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y_teYFK1iwZA for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 03:25:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E945B4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122e; helo=mail-dl1-x122e.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=kJNYUwio
Received: from mail-dl1-x122e.google.com (mail-dl1-x122e.google.com
 [IPv6:2607:f8b0:4864:20::122e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E945B4007C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:47 +0000 (UTC)
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso17185304c88.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 19:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798773947; x=1799378747; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bohECiEgrJgRHrgEjo8A01ufniiSvEzGxjUQ08g5BcM=;
 b=kJNYUwioKJxTGOAqYb9JqkZCl+TMdHkl2UaLcaXEtvtFCTXTt+2XdoO0mSB60Wdok5
 9WR2zp2ovfgiNLmUNgg4hAIJ1a47Noopo9SiEVvONAIvT5dbgmpA+ohVOR5zuxv69QqR
 vVmHBKj1IUsDmCnLga44q57o6sJSJzwpJGdtcL5WZYHjUY8DhSVuX8fQ3Nbyqno9rTIG
 HVUxphhRxKxQpjZVrtMw8V7ELcf1BuAkhUvnHn/yAhspsdU9ToBCdL5JjmiDx1attT+n
 wyOqt1TQH0ya+xPrrfJHWod3FQ2ffKVtjgcmeCxL9qwWoQDc6bLkEkM19QR0Eumyybxw
 J8rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798773947; x=1799378747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bohECiEgrJgRHrgEjo8A01ufniiSvEzGxjUQ08g5BcM=;
 b=osJ1pGABOSXlSaBUSdhtJOdi9rX7nuQ3y01gwTN7b15kaJtk5o9QvJQsvZqVoBLxdr
 kc8btAlSxpN6ipZJlD/Y/4MeInwe5LdcNlomj5Uj1zWdE0ITR9tdRGjHY76VoaJ0Whie
 mtfVdEM7BO02jVD/sDpu/9ezU4Z1Fo1KtDlYQES8XFf2LiPIq1sKHUDj/S4jlmVzUEHp
 gCXsuVsoUUTmtUXBbPvLE5aWMIh9CfurVN96KqsmIe123JKw2xqlDXwueRI2QS7Icjhu
 FyZK/yQ7U3Zh6p0mLpoHU2F8W46tQ4ICo/lz2zv5oH45yT9iNZAC/aFeclS0GbXCohUJ
 1v7g==
X-Forwarded-Encrypted: i=1;
 AL+hErE7/dBV2n+ZKA6qYEr+c/aSaaWhY1h4EGC/L/j3aLF46n4UB0UoChbs1w+jLIsQR9XCZUH4idOxApNEwvkaIdA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFDF82Bv2AFrDYTMjHbGeh//6dkWQD0JVGIGVE0HtHvu59zdU5z
 4hSMs6peuTuaNy1eeiwITryGbdyci0+hi8zGDt1P6Cti66z1kEZfeEdO
X-Gm-Gg: AZFdTZdGaxyFKMCX5u/1Z7tNzVkXPqxAy+YTZhW1saWdIw5MwxWeOXFmEMk3iYVg1du
 dgZg1EYHwgYvT2XRlWYIP2c0cOUTgHT65LaskRr+kKNb44nYvwsp3pmS5fmbBvNpI3ptWwww4lZ
 O4qiWyp1VZHQofQ7WTadceufJFt8+w8XOUCsNi1HyZTQMiEzzupcUOG7E3iYIZmTdL2ncv55J1T
 58m8ohz5+DgXIKMM/npUiC3aLeimOzSEltq9PnhYaMOwrlsVtcSW1hjZhOwvCZosJI9ceOiF0kj
 CDWan3XE0gr+He3FqWDFs2c/zmeYoFJFPQiDxLlieSLGg+EOpWhMPBSU6rOh+lKBC7M2I8jdOvs
 wFQ8ISOYivcfQPVBGhw9N/kzZYLBWsVfjt92x/raWOAjo0LdAjDdCfDJ1oZt1PE2MUyG/pl0xAo
 W8AJb5OMuIolD7zvlvfq3ie3IdcvnGljvsm27FGqV30/XBBF488vTuyfCyy5cCVAwV8qPpBt/0q
 P6oGNDe7lauFy/SgDvLNQgZcp7DsDGiOcWtegllVAHV28bBnVFfpzFtSii2DJbh01d2UfHjNZnk
 d8ukUNysjgtFMabGt1Kf1z7hV7v9bhSUJtZnS66MKBaVKAx1aTu2NfEP/1EG7EzbotTWkGw+2gm
 cKRyRmy/3kxWC9XmoVuIOYQlGfgFM+ApzrpcDWjarBPLUlzksuYMSEunF5wwxJa0xaFu/uETiNw
 vSp+NwfpBvd089GE7Lg9g=
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id
 a92af1059eb24-1c9b731ba07mr31921134c88.12.1798773946858; 
 Thu, 31 Dec 2026 19:25:46 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 31 Dec 2026 19:25:46 -0800 (PST)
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
Subject: [PATCH net 1/4] net: store RX hardware cycle timestamps in
 skb_shared_info
Date: Fri,  1 Jan 2027 11:24:28 +0800
Message-ID: <20270101032431.31469-2-kerneljasonxing@gmail.com>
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

Commit 97dc7cd92ac6 ("ptp: Support late timestamp determination") added
void *netdev_data and ndo_get_tstamp() so dual-timer drivers could defer
RX timestamp conversion until __sock_recv_timestamp(). Passing a raw
driver buffer pointer up to the socket layer causes Use-After-Free when
RX buffers or skb->head are recycled/reallocated before recvmsg(), and
leaks kernel pointers on paths reading skb_hwtstamps(skb)->hwtstamp
directly.

Union RX-only u32 hwcycles directly with TX-only u32 tskey in struct
skb_shared_info to avoid adding extra space in skb.

Add skb_hwtstamp_cycles() to convert cycles. ptp_vclock_cc masks cycle
counters to 32 bits (CYCLECOUNTER_MASK(32)) in timecounter_cyc2time(),
only the lower 32 bits of an RX free-running cycle timestamp are needed
by ptp_convert_timestamp().

Update get_timestamp() to fall back to it as the following two
patches/drivers removes ndo_get_tstamp().

Remove netdev_get_tstamp() since it's no longer used.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/linux/netdevice.h | 12 ------------
 include/linux/skbuff.h    | 14 +++++++++++++-
 net/socket.c              | 19 ++++++++++++++++---
 3 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index fa95ce92fab0..6e560cede2b2 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5459,18 +5459,6 @@ static inline void netdev_rx_csum_fault(struct net_device *dev,
 void net_enable_timestamp(void);
 void net_disable_timestamp(void);
 
-static inline ktime_t netdev_get_tstamp(struct net_device *dev,
-					const struct skb_shared_hwtstamps *hwtstamps,
-					bool cycles)
-{
-	const struct net_device_ops *ops = dev->netdev_ops;
-
-	if (ops->ndo_get_tstamp)
-		return ops->ndo_get_tstamp(dev, hwtstamps, cycles);
-
-	return hwtstamps->hwtstamp;
-}
-
 #ifndef CONFIG_PREEMPT_RT
 static inline void netdev_xmit_set_more(bool more)
 {
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 4ad79de78f03..93c3759afdb5 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -618,7 +618,10 @@ struct skb_shared_info {
 		struct xsk_tx_metadata_compl xsk_meta;
 	};
 	unsigned int	gso_type;
-	u32		tskey;
+	union {
+		u32	tskey;
+		u32	hwcycles;
+	};
 
 	/*
 	 * Warning : all fields before dataref are cleared in __alloc_skb()
@@ -1819,6 +1822,15 @@ static inline struct skb_shared_hwtstamps *skb_hwtstamps(struct sk_buff *skb)
 	return &skb_shinfo(skb)->hwtstamps;
 }
 
+static inline void skb_hwtstamp_cycles_set(struct sk_buff *skb,
+					   ktime_t hwcycles)
+{
+	struct skb_shared_info *shinfo = skb_shinfo(skb);
+
+	shinfo->hwcycles = (u32)ktime_to_ns(hwcycles);
+	shinfo->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
+}
+
 static inline struct ubuf_info *skb_zcopy(struct sk_buff *skb)
 {
 	bool is_zcopy = skb && skb_shinfo(skb)->flags & SKBFL_ZEROCOPY_ENABLE;
diff --git a/net/socket.c b/net/socket.c
index 2f2c89abd23d..7c4856c1b029 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -888,6 +888,17 @@ static bool skb_is_swtx_tstamp(const struct sk_buff *skb, int false_tstamp)
 	return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
 }
 
+static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cycles)
+{
+	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+
+	/* ptp_vclock_cc masks cycles to 32 bits; BIT_ULL(32) keeps 0 valid. */
+	if (cycles && (shinfo->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
+		return ns_to_ktime(BIT_ULL(32) | shinfo->hwcycles);
+
+	return shinfo->hwtstamps.hwtstamp;
+}
+
 static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *if_index)
 {
 	bool cycles = READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_PHC;
@@ -897,11 +908,13 @@ static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *if_index
 
 	rcu_read_lock();
 	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
-	if (orig_dev) {
+	if (orig_dev && orig_dev->netdev_ops->ndo_get_tstamp) {
 		*if_index = orig_dev->ifindex;
-		hwtstamp = netdev_get_tstamp(orig_dev, shhwtstamps, cycles);
+		hwtstamp = orig_dev->netdev_ops->ndo_get_tstamp(orig_dev,
+								shhwtstamps,
+								cycles);
 	} else {
-		hwtstamp = shhwtstamps->hwtstamp;
+		hwtstamp = skb_hwtstamp_cycles(skb, cycles);
 	}
 	rcu_read_unlock();
 
-- 
2.43.7

