Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8279B606A697
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fQ5eI87l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSC6YV2O
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 590F682ED1;
	Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sEm3S7Johf8t; Fri,  4 Dec 2026 20:44:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0620782C3C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796417055;
	b=G29jqZqGo9dchnTaODYPotVJZRlVjz42xAea2RNHBGtLV+b+BBmsH5p/hW6lPmRev+an
	 iVnvioo0W6LZlWHBfOwyPButyED7QDXMaHcage2tdNPqmW33mbYzKmSjhP2g7CKrTS8/f
	 P+Z7zV02sfPaRKR+fEJACx5NrwlSpC9ODkxdML3Kl/OswJ54aGB8Q1bRI8tQNOfTHAsqq
	 oj7aSoiw6QQHxWQ+ZghTQmREZESUfQ0wij2WPCBFzNjjcchs77r9+bkBCKDU9wypZw2vx
	 5WNGHKb4CUMJ2WuiEGYQ0puts7E6x8j5BqfvQjnYyFEeyltcuoTLCKu7QRuJYPlxd6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796417055;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
	b=AoqM2vriKFEbB7LPVX2WPfRkapGaRWXzVAEN269aufPn7ABz9ndGCuvZtVGh4q+e3WGc
	 lmur+Ga96tc2qmmLPrp3ecIMPAFnCmFfYDkSdKLVxiAdT7yH8exgl9EUkX9cyDC7QCQKS
	 bv3xNcldrNgcdwOs4fH5YFfyn2B5fwaDTLE/p/G8/0Xi+pPu/RJ8M4dcsvdmh/yDuNpO6
	 EOPddcUSe6j0AICfyQ0G/P6PwZzF50NEzx8SacDt6m89prbaMCZJy45t8dVYPsUSUa3k6
	 Ya2ZFVdoSBesyFAfqrsWpNVmcqzj74Tgr9284D+DMt+6F7Ryky8k1HercN1TWG1FNjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796417055;
	bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fQ5eI87l18xeRf5qTi+5dY7Om85ry1suVQztJMzBNrpcxzGvUVkHqPv2Xp3ofTL3S
	 UHUOotNlhJKjyxZlrB+iyWKxxB5w1t6VX5+GCnoyJu7GcJiBkm4WmfE7Oj5gTH4is5
	 CYAx3kDYD7y7J6kSzo/i3quyJzlq8OymnQp9Dqy/XA1UwLSFF5vz4cT33bWRCs8qR5
	 sa55Ou4RPSV+DWiGnV0OsF4uOeAkOlcbUMFHtW455O6Bj69n45r/lBq8OwWRjWq62t
	 YALboRPRQFXUCxQ2T8TrHNn/ozdxFBw6/1GNcsQDM/kwd07thcGS/R901iqTggW7zw
	 xzntzvm1TP08g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0620782C3C;
	Fri,  4 Dec 2026 20:44:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C03B9BA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 220F94049A
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GE9ItL3WNU-B for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 20:44:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 29EB240141
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=technoboy85@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mSC6YV2O
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 29EB240141
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:11 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso912333f8f.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 04 Dec 2026 12:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796417050; x=1797021850; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
 b=mSC6YV2OK/ByEWKT8/LxzukrQqOe643vQprUERAfxRJWTMMMGyMCiAo673gvFrQKGc
 t7VDYbN4uETBR9hiaRiQvCjw3DEOpEQ7Uf9KSdpdT3h5iqh+i7YpfsezQ9Zcx44Qq+Vs
 tw/tIEHHcN0Y6+XNex+yztBH3WQE2uSw4LqKw5gxyatK4m1TPsPGiBwOO8I1pBHhpi+c
 IXXRiavxvDbJ78pYz1lxbSseMWPk5a0FOtoDeTBmPYNH5ZRwAkJNSmfEV+EZ/rtZrKu5
 Qng5CpY8bDX26Ao4nJaBiyvTpPLspCHgYepQSSdchv7YOny6iHqs6vVhGfOtbr6vf7PZ
 b04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796417050; x=1797021850;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
 b=vPE528vfaCvztGQIB0hx4BX5zvdmoQzenJT+SQ2OZSdE/CVqjvFA4FxcFmXpmmfmYf
 hRPUs3nPAhQ24zsHAR9b9XyIOMmtC+wSPS8gwFAhZbmNgiP9TR3yiDjRzEuLIaE3OTr1
 QxEqieyQg67qggXriTUEJytwqmMJdnDvJaSfrg6APMY1raN59MlPCdUxYolBoGxElA7R
 5tOKdJff8T8ENxbFiiXGzYV6e9u9JrlEZt7lVTRvzEftdsyqZ2De4hO0sLBdp6+uk7ME
 aXwibyQs84gzBPCmYbGcr1yaovSatDLlxYas7BY09JqlTqr2/Zkr3BBt1LII9vSVf6XT
 S5yA==
X-Forwarded-Encrypted: i=1;
 AL+hErEocn7n1JNoiOC+I/E4ACXJ7w6GPUtZxECu2A7WvRs9cCdWGhYquS4KhWKuP62PVsIeRkCiYDFG9QUw3oRhdW8=@lists.osuosl.org
X-Gm-Message-State: AB4q+uExCHrhHWsK/hdUpjSTI7Y92n1rv4QMrD/10LEYcS0y2GevXX9M
 VYyntHL4TyHbzV/P9oc7rlaDcoKbtKeRMEBlIA1Oi6CFTkYDim8doaYG
X-Gm-Gg: AZFdTZffM2x0kU1/HkPneVD9J5bk+87OWiTT8098XDTIa0andMqm/p+JyXcX7qtd+5j
 ipBewfhMpLPMe7V5oX604r6SkYdYfk1EWRMrU97GdyhLDkZ71qB6YzGmxr3/TWaGEqvpTiqUCVa
 mtjC7qhau2CEMKEMFYzLaAdQnJMXaxB4DGqPkq36aCJYhpfrgNmPwkWyUGC4oA3zLQf0SnKouYX
 xandAgtkpElZJ61yeP+02xD4ED+zu2E1c+4Ob9Fn8i7i3FVsNISkYBgHSfU0V7XMos+ry7LPJB1
 OVaogySxO0jT+iWLiaoc3T1lKPVundf8Fcvx8QqyMElhnoT7rgYghlLHa61eleXp5zVL3qnwaVd
 cWviV/LYYqHuyqhFxebQn4SsdlUeFF8oXAykS84i877TT54FHJNInkVhnTSu/ZUfyJHPnpa0na4
 sjon3/MIn/pQk85tntr6ExPJPnyy5gdERaAEiVxLNleAsEFOSmZ/LZpsZqdZSIvofmP71Q6of06
 aCxmVC3KF2Ea8hHHvOF/pyOufof+z5H53aBO2t9wRuELbQANF+x7j2ssmpxhC2CZL3Z4rnxjiOq
 QT3qeqCJAWzcDhrNNe+b4FckvBwoDdSmoKmO1oZ7g0XC
X-Received: by 2002:a05:6000:4310:b0:4a7:790c:4a56 with SMTP id
 ffacd0b85a97d-4d1e909af5cmr6429232f8f.33.1796417049882; 
 Fri, 04 Dec 2026 12:44:09 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 12:44:09 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Mohsin Bashir <mohsin.bashr@gmail.com>,
 "Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 1/6] e1000e: clean the Tx ring from NAPI in MSI-X
 mode
Date: Fri,  4 Dec 2026 21:43:55 +0100
Message-ID: <20261204204400.87468-2-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In MSI-X mode, which is only used by 82574, Tx completions are processed
directly in the Tx hard interrupt handler, while in MSI and legacy
interrupt modes they are processed by the NAPI poll routine.

Freeing buffers coming from a page_pool, as it will happen with XDP_TX,
is not allowed from hard interrupt context.

Make the MSI-X Tx interrupt schedule NAPI as the Rx one does, always
clean the Tx ring from the poll routine, and re-enable both the Rx and
Tx interrupt causes when polling is complete.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 32 +++++++++++-----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..996bd6f5fa83 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1934,18 +1934,17 @@ static irqreturn_t e1000_intr_msix_tx(int __always_unused irq, void *data)
 {
 	struct net_device *netdev = data;
 	struct e1000_adapter *adapter = netdev_priv(netdev);
-	struct e1000_hw *hw = &adapter->hw;
-	struct e1000_ring *tx_ring = adapter->tx_ring;
-
-	adapter->total_tx_bytes = 0;
-	adapter->total_tx_packets = 0;
-
-	if (!e1000_clean_tx_irq(tx_ring))
-		/* Ring was not completely cleaned, so fire another interrupt */
-		ew32(ICS, tx_ring->ims_val);
 
-	if (!test_bit(__E1000_DOWN, &adapter->state))
-		ew32(IMS, adapter->tx_ring->ims_val);
+	/* Tx completions are processed in NAPI context, the Tx interrupt is
+	 * re-enabled when polling is done.
+	 */
+	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
+		adapter->total_rx_bytes = 0;
+		adapter->total_rx_packets = 0;
+		__napi_schedule_irqoff(&adapter->napi);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -1968,6 +1967,8 @@ static irqreturn_t e1000_intr_msix_rx(int __always_unused irq, void *data)
 	}
 
 	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
 		adapter->total_rx_bytes = 0;
 		adapter->total_rx_packets = 0;
 		__napi_schedule_irqoff(&adapter->napi);
@@ -2683,13 +2684,11 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 						     napi);
 	struct e1000_hw *hw = &adapter->hw;
 	struct net_device *poll_dev = adapter->netdev;
-	int tx_cleaned = 1, work_done = 0;
+	int tx_cleaned, work_done = 0;
 
 	adapter = netdev_priv(poll_dev);
 
-	if (!adapter->msix_entries ||
-	    (adapter->rx_ring->ims_val & adapter->tx_ring->ims_val))
-		tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
+	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
 
 	adapter->clean_rx(adapter->rx_ring, &work_done, budget);
 
@@ -2704,7 +2703,8 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 			e1000_set_itr(adapter);
 		if (!test_bit(__E1000_DOWN, &adapter->state)) {
 			if (adapter->msix_entries)
-				ew32(IMS, adapter->rx_ring->ims_val);
+				ew32(IMS, adapter->rx_ring->ims_val |
+					  adapter->tx_ring->ims_val);
 			else
 				e1000_irq_enable(adapter);
 		}
-- 
2.56.1

