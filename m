Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB25606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 03:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OBPl7NC0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h92OA8ln
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F85E80B91;
	Fri,  1 Jan 2027 03:26:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oo_fmCNgHfrb; Fri,  1 Jan 2027 03:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DB56E80B95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798773963;
	b=C8xhhJL2QaIg7ViRmXgH4kjSWnHORlikKL+dbg4o8ORJL4SHFSOSut6m5X+8DHkpZI81
	 4USYgNYlO12qCS8OJg8Pwc9WhXp/Pk5i3LfokBfPK213Z7HdJGYbGkwSEBShgAOSZLBf6
	 l6nV8/YzBL2AcRAzqDZTNrmVGY+FiFmBZTkdCN1l4rXyik3U4Q5L8zd1cyZsYfzPe41S/
	 GeBnBhjsomt7dBHdpAS56YbC9aodr4kGBAQuUHgAC/vJpiu3J0hBbragZO1SLuLaq4Ob7
	 h/g2NdNSeHn/dNzCokWXnZlCtc6xDKcFuuSzlbvs+RnCaTBBiaiEN88vB4hiDgAvSHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798773963;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vXTI60kcdoOgGJCsG9q34i3m0syy/OeUQnxzge8JAsc=;
	b=eiz6iHr9sISwiXT+HQHqPJoJBklqFgGa2PYmQEZz6YoQHwV0TdGM3kORIOCSAiVA06oQ
	 bcAgrfn5qFJfv4voPnE2ALfoZNIj5xJkHSdjTYi0zGSx+V61Hf+TK9UFy/AOjfCfvFm80
	 4qTCUQR7oE+aR69l6/cfgiEH/kuwBKqpq/3rh9xa0JaHMcZcNoovOT/AQoQFkA19SXxOc
	 8zO3OGzv7jZEEmfkC2oJehWDQRDdMu6sIZ0XRZVxY3OQMDeAVrPxZPR4nLpJWzHaxfzM3
	 zMcUzPAn5w4DHV5Kcot8yOIb7LJWrTEWq9yD4akGLbPvMvCnsXAMJ78DhRBdTcy/SGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798773962;
	bh=vXTI60kcdoOgGJCsG9q34i3m0syy/OeUQnxzge8JAsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OBPl7NC0k6jMP09mox13BYCPM99NKqtH3qU3UqpH20YR6KnzRduoCuQ1SSF6KYtcu
	 tGwKjYDZqxa0N4HEqsMAKLvl8KwgCXyC17eRaCc9ghtuAhxZl91U7IXfNPxwFjfnwL
	 3sVONQF1+cVGtByR3jJSYqU1e0lngWA/uLi1maq+0OeWCeX14MIFiys/D8jW87RGZ5
	 TpVlQZTQEX52F73luvqgWk6vWHXLt9o09bh2eEunr0ofk+FJN0QbkFBWDtObngxVnY
	 sgA7c7kDrXc92XU4EjlsmYjxwt6vPOO/w7uSFCWYQl01lH2BLVfVQ/WV+Ivi2hFuXt
	 A4w+xhU4tFidg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB56E80B95;
	Fri,  1 Jan 2027 03:26:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B91B976B
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:26:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AAC45405DD
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:26:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4yXhW8exj6Xh for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 03:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A600E405D9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=h92OA8ln
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A600E405D9
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:26:00 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38af265f23cso18849813eec.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 19:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798773959; x=1799378759; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vXTI60kcdoOgGJCsG9q34i3m0syy/OeUQnxzge8JAsc=;
 b=h92OA8lnQK1RXp1/NE4asRz9C6cub388mShsHQt7VL7XqA9VRQZMh5DGC+e6kRdpiC
 XXQe82XBub/fWiX8Dh7tBIcvo+sKWxWX1OoStnaUEfCJozo/Qeb6qVbJ0iuE1me3p4wp
 njEQLHv/YwP58hmBsFC09sXD/+peOk1Vo2y/mCOEP4Yv2T7d+gZOj6DM/U3+km+TDD0M
 lr3lbaYpT0fKPAvrz8byEUlR5M1VuhB1/IslGoUM4iYW6bOwMIVjDy/F7gzr2eFQoljy
 NX6MdL/CVZf7he1qYKJN8NVNL7r+R5u51WOcsCHjzcv0OP5wOtanGXmw1fUyfzIEksK7
 12JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798773959; x=1799378759;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vXTI60kcdoOgGJCsG9q34i3m0syy/OeUQnxzge8JAsc=;
 b=rUGLgJHL9DL3RKHsjzRYSOUodlZVcRAQE3gSsB4+ohwRq/xMd8tYCPuNjQ0WOmr6jU
 gClkQDcQUYeQZiDpM+ltKS9S2v2C2yJJHzR87G3HTy79YM6OuFiE9AMo/gj97Iv0UsJm
 uxvR/UK8hpwziA0WmeOimA2R6omQPqxxxdn2r9qB99yKBoGsTJkqOBme3nHDPluUNe4I
 wZpXl+81No9jkVQeD88y4eekBp0VWyJbBLyb82uF+iwo30BZTKbbAi6+bHv9MmTJ1a64
 7jC3EygpeznBuOFQEfo4zrK8amJ3FWolb+ZMSOSfSC3lhgw/kdiObgcZw/arPLeM4e6M
 Jppg==
X-Forwarded-Encrypted: i=1;
 AL+hErEIIvtDv5su4iwSE6DSc7d1yDWt7jNhWS6bnkySP6cKUJEz/ukqcZfpFSnMTkxvI2fteppRGy7pIHfx/tEPAC4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uElQeHtULVSGJDRPVSBRQHuoir4IIXWof0h+dqNZOJA2RinlSMu
 A0OAJHXBZuEDgHtynwjQfvOS1hputRTEh0cAFjS/Ho4rieVOraav743A
X-Gm-Gg: AZFdTZef4qQRRxZ5b+OPs5qY8gX/WWtSnZQsEeLnMaOXtDlvxZT/8z109aXwJ96HYe8
 UZT2aBztFJWdM4JX83+hzVpr9c0yi6C54AUh6mm4Gqi2r4Gf6pq6phX6ltlgqnIVHAqge5OJkmX
 +M6WmS/gLnuCls0PM8tnHX4kOch7+R7IDYSw9G04r19W9/TGQLDk+/uVMW/gFiZLDrHf2joErgP
 tYh+r/95uPM0mC7Q0IJXKNZhQIDFNK66H8ZqyEbph8+s+Q+UQPYgC7cFMuNRfJukJEOIrENpRFA
 u8OJKIASw4X1XQaf0d2HEHsv5lqMg380FTxKXLPuK41Tu8OPSIQhaj74jVud6zntfiGQdFfuzoy
 6WwtcU9V5LcH9XzSFTC2SicY40/PiTgl7wOfRrTrb5lwQqNwf/8l3uT/J5I0heKzmEG84ArhYjB
 yMGE26Qo/ECds+CIonexlsgfWB4otKiri+exKXB/qI6fsCPQHlxNzZCO6itl7e1SYZoOTIzYKdp
 s8QmksD8ET3FBQhMWYmf5JKWMBzEWlyILAn/pwNu0nzyu/RpJjTnuGZVZWjZu8c6XKcpSFlAO9C
 UUDbz1LHhuaQSCsqnMBPVdaKazgVRUmTsXsTtJmuzgvJ8lXq6hygkguHhArPe14jt6+5MFMdOS2
 DFbYtBWlmuwEK56DLfDkEf8V06ziE7PEe54mGQaBNvjnm8r5sjG3fQ50+98PzUqcdUzQO8wdMGM
 z81E1bbXWsvMQuTcvIf8c=
X-Received: by 2002:a05:7022:283:10b0:1b6:1e04:6f2 with SMTP id
 a92af1059eb24-1c9b383220cmr30499412c88.3.1798773959404; 
 Thu, 31 Dec 2026 19:25:59 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.55
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 31 Dec 2026 19:25:59 -0800 (PST)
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
Subject: [PATCH net 4/4] net: clear netdev_data and ndo_get_tstamp()
Date: Fri,  1 Jan 2027 11:24:31 +0800
Message-ID: <20270101032431.31469-5-kerneljasonxing@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With both igc and tsnep converting RX hardware timestamps eagerly in
NAPI and storing cycle timestamps by value in hwcycles, three places
(netdev_data, ndo_get_tstamp(), and get_timestamp()) have no remaining
users.

Remove them to decouple from L2 net_device_ops callbacks and restore
struct skb_shared_hwtstamps to a pure ktime_t container.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/linux/netdevice.h |  9 -------
 include/linux/skbuff.h    |  7 +----
 net/socket.c              | 56 ++++++++-------------------------------
 3 files changed, 12 insertions(+), 60 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 6e560cede2b2..b776a5f2339f 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1462,12 +1462,6 @@ struct ndo_fdb_parms {
  *	The caller must be under RCU read context.
  * int (*ndo_fill_forward_path)(struct net_device_path_ctx *ctx, struct net_device_path *path);
  *     Get the forwarding path to reach the real device from the HW destination address
- * ktime_t (*ndo_get_tstamp)(struct net_device *dev,
- *			     const struct skb_shared_hwtstamps *hwtstamps,
- *			     bool cycles);
- *	Get hardware timestamp based on normal/adjustable time or free running
- *	cycle counter. This function is required if physical clock supports a
- *	free running cycle counter.
  *
  * int (*ndo_hwtstamp_get)(struct net_device *dev,
  *			   struct kernel_hwtstamp_config *kernel_config);
@@ -1716,9 +1710,6 @@ struct net_device_ops {
 	struct net_device *	(*ndo_get_peer_dev)(struct net_device *dev);
 	int                     (*ndo_fill_forward_path)(struct net_device_path_ctx *ctx,
                                                          struct net_device_path *path);
-	ktime_t			(*ndo_get_tstamp)(struct net_device *dev,
-						  const struct skb_shared_hwtstamps *hwtstamps,
-						  bool cycles);
 	int			(*ndo_hwtstamp_get)(struct net_device *dev,
 						    struct kernel_hwtstamp_config *kernel_config);
 	int			(*ndo_hwtstamp_set)(struct net_device *dev,
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 93c3759afdb5..b4a64d8c32ea 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -456,8 +456,6 @@ static inline bool skb_frag_must_loop(struct page *p)
  * struct skb_shared_hwtstamps - hardware time stamps
  * @hwtstamp:		hardware time stamp transformed into duration
  *			since arbitrary point in time
- * @netdev_data:	address/cookie of network device driver used as
- *			reference to actual hardware time stamp
  *
  * Software time stamps generated by ktime_get_real() are stored in
  * skb->tstamp.
@@ -469,10 +467,7 @@ static inline bool skb_frag_must_loop(struct page *p)
  * &skb_shared_info. Use skb_hwtstamps() to get a pointer.
  */
 struct skb_shared_hwtstamps {
-	union {
-		ktime_t	hwtstamp;
-		void *netdev_data;
-	};
+	ktime_t	hwtstamp;
 };
 
 /* Definitions for tx_flags in struct skb_shared_info */
diff --git a/net/socket.c b/net/socket.c
index 7c4856c1b029..8eb724b94c9f 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -899,30 +899,7 @@ static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cycles)
 	return shinfo->hwtstamps.hwtstamp;
 }
 
-static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *if_index)
-{
-	bool cycles = READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_PHC;
-	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
-	struct net_device *orig_dev;
-	ktime_t hwtstamp;
-
-	rcu_read_lock();
-	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
-	if (orig_dev && orig_dev->netdev_ops->ndo_get_tstamp) {
-		*if_index = orig_dev->ifindex;
-		hwtstamp = orig_dev->netdev_ops->ndo_get_tstamp(orig_dev,
-								shhwtstamps,
-								cycles);
-	} else {
-		hwtstamp = skb_hwtstamp_cycles(skb, cycles);
-	}
-	rcu_read_unlock();
-
-	return hwtstamp;
-}
-
-static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb,
-			   int if_index)
+static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb)
 {
 	struct scm_ts_pktinfo ts_pktinfo;
 	struct net_device *orig_dev;
@@ -932,14 +909,11 @@ static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb,
 
 	memset(&ts_pktinfo, 0, sizeof(ts_pktinfo));
 
-	if (!if_index) {
-		rcu_read_lock();
-		orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
-		if (orig_dev)
-			if_index = orig_dev->ifindex;
-		rcu_read_unlock();
-	}
-	ts_pktinfo.if_index = if_index;
+	rcu_read_lock();
+	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
+	if (orig_dev)
+		ts_pktinfo.if_index = orig_dev->ifindex;
+	rcu_read_unlock();
 
 	ts_pktinfo.pkt_length = skb->len - skb_mac_offset(skb);
 	put_cmsg(msg, SOL_SOCKET, SCM_TIMESTAMPING_PKTINFO,
@@ -968,7 +942,6 @@ int skb_get_tx_timestamp(struct sk_buff *skb, struct sock *sk,
 {
 	u32 tsflags = READ_ONCE(sk->sk_tsflags);
 	ktime_t hwtstamp;
-	int if_index = 0;
 
 	if ((tsflags & SOF_TIMESTAMPING_SOFTWARE) &&
 	    ktime_to_timespec64_cond(skb->tstamp, ts))
@@ -978,10 +951,7 @@ int skb_get_tx_timestamp(struct sk_buff *skb, struct sock *sk,
 	    skb_is_swtx_tstamp(skb, false))
 		return -ENOENT;
 
-	if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
-		hwtstamp = get_timestamp(sk, skb, &if_index);
-	else
-		hwtstamp = skb_hwtstamps(skb)->hwtstamp;
+	hwtstamp = skb_hwtstamps(skb)->hwtstamp;
 
 	if (tsflags & SOF_TIMESTAMPING_BIND_PHC)
 		hwtstamp = ptp_convert_timestamp(&hwtstamp,
@@ -1003,7 +973,7 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 	struct skb_shared_hwtstamps *shhwtstamps =
 		skb_hwtstamps(skb);
 	struct scm_timestamping_internal tss;
-	int if_index, false_tstamp = 0;
+	int false_tstamp = 0;
 	ktime_t hwtstamp;
 	u32 tsflags;
 
@@ -1060,12 +1030,8 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 	      skb_is_err_queue(skb) ||
 	      !(tsflags & SOF_TIMESTAMPING_OPT_RX_FILTER))) &&
 	    !skb_is_swtx_tstamp(skb, false_tstamp)) {
-		if_index = 0;
-		if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
-			hwtstamp = get_timestamp(sk, skb, &if_index);
-		else
-			hwtstamp = shhwtstamps->hwtstamp;
-
+		hwtstamp = skb_hwtstamp_cycles(skb,
+					       tsflags & SOF_TIMESTAMPING_BIND_PHC);
 		if (tsflags & SOF_TIMESTAMPING_BIND_PHC)
 			hwtstamp = ptp_convert_timestamp(&hwtstamp,
 							 READ_ONCE(sk->sk_bind_phc));
@@ -1075,7 +1041,7 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 
 			if ((tsflags & SOF_TIMESTAMPING_OPT_PKTINFO) &&
 			    !skb_is_err_queue(skb))
-				put_ts_pktinfo(msg, skb, if_index);
+				put_ts_pktinfo(msg, skb);
 		}
 	}
 	if (tss.ts[0] | tss.ts[2]) {
-- 
2.43.7

