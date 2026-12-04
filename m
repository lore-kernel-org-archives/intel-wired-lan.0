Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A616A60A2624
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=o9SCBIxx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OItZAGVt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A04B4056A;
	Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cf-lmYaWXVv4; Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D1C5B40985
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796417055;
	b=bS/EW/GuU+LQG/plfZqNCMAQGyK9is2FZopW9IJuoQ5nZb4Qa0zVem+ar2gsLpZYRCvh
	 JlB+eS8R59wHn27wtmxG8TcIyajcx3hn5l6opDnZgd8zz3L+D8gcx9TBxdMQhLW7EVlkr
	 fJEAxFLy1RdlimqmrG/eUHpuret6edSw9VfzKHvbucRc3FuV/j/amv5o6BjFWx48IXEuK
	 Rr5EojyXzd7HluwsSv7rRbGturuO2fkh1mLq+85uRwdvzKnCg/CJ0ppn83Mx14AQ1Owzp
	 l+9fA+3d3+n3U7zjXE5N1pNs1CiFM69OcD4ZcPmz1kEGeXbWpxvvXbi2UHE4h9kk5wg==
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
	bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
	b=fEye2MvFUeR4SKwDmld27tLc6al0BiB2H12UKK7SwM/7j2EufD1X+iJPyIcfB8318HG2
	 KbS/VMuG25NmfuIgHA6hD8ZWCPWdc0EkXCSr7RUcQ9BikEkNDa7JfjMGiutZbo8fhAcMN
	 enbgdBgIc+fS5/OITGnKZr75paLHQ06oSad27bgNcwW5j2hU1Jc322fbwiUI0jFDtJgVk
	 97rrz+XiJuGg0YKoRzeUlIhHzEQ8tRWzFziCGznkSHxstqm4OE8NYbzOeDIUNxkTt7HSm
	 I7nFlmrMVEKafXT872W5O+RLN5tEZEUMkiiXguiV1TL5hn0zKwHL8aWh4gpK5fTKzrQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796417055;
	bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o9SCBIxxMMoAA2dxWO0HxaWTT8dbKKbIlbe2e2bPg9fvrtFK5Vl+It1Jlf4tOQMM/
	 6xifWCpMxana44R2rCGsAJMBu9FWstDrHhsJ6k9jaVwUYzm7uwyeVVQnV1mL1WZ7qP
	 ZC1JA37hWMPh6PkG9fipOBwEWf6183MZ8G5MCdlKKHNjMOTHX0e5vicgF/VYxYKHAK
	 RNvwpBhSCGVbbEEfxSDo6XKIPnPm5AeoOvx6u7zNz5ej+kF96V2HT86rjeYA8oWMSt
	 3LuKWvu4qQ0PoVt1EZnY6ggTmrm+IZEjIx9Mv9S4ZTwwWMyN5s3ixhFjlzwRfshzcM
	 65fLr0GeS8W+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1C5B40985;
	Fri,  4 Dec 2026 20:44:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E53A9158
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D722382C3C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HECiKrNY067n for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 20:44:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4B3F82EB6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=technoboy85@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OItZAGVt
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E4B3F82EB6
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:12 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so1086095f8f.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 04 Dec 2026 12:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796417051; x=1797021851; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
 b=OItZAGVtoC48Pk3L3dA8gwOFlEY/BrmZUPD8FkZSPm1asfj5iEyfZ0FTSO+qIl+6cb
 CcXPk2nyi158l9JhSiYS4m5//VC2S0aA79feSV80Iu+9+41X/CSAdhzu2/f26aHvUc5K
 y39zeYwEm/CJGAxqB3GFCBaqSgMw7/3gtUDnLwcVkbg+83qKoMHPn9q8S09qheOyQfxm
 FV8ud75O2DESlLO3p/QDHgZAvB51iYLGnlEruX1GRLXY7I16SVArpVG74Rbg0SrVuLkC
 Wgi0Hwq20N5PKSRB2z53O72QTLkN65dh2ehEyfueGGfDAv4lQxj+QddYI4f8L0N45kOT
 f3nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796417051; x=1797021851;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
 b=k0cxEUyYWABCdTqHhfNWWtnxqsFgg0yKeokIsTC8AgZapdYU8AcdHpJsO61ohxv0wG
 O1h3U0z6AlVhW+GLumDy1y2+JWrl8i5j4bpIqXwJbhhMOIrdc5Lmrv2eDSbhc8/YCgYJ
 Z3+uA4sQLumanNnl8fwVDip3oomtQ7wGRmA33yAMfiAAuA65LHXS8tZ7mVtt+SccEfJa
 KQpWaFspzmJ9BMOUfBgZ5QzeXUp60ueWrBGAPeybdhsePpe9mJ0g2Tngu8SuF1V7vns/
 kS2qhs7qm7Thu9ix+g0A9O8LDnAyp89djJzvoMevYPksxsvcA8Pt0SieHLEXPahAhEF/
 MbYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJrVMAG/gJsGldfqPIYZEbUrjJDv0tLXYLc+EGFP/y9lNXn8ql85m6dGNhw1VZOBw+l/b07A5uKK9Wdu2el5w=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFZ2wU3+iG8d/WkRIzTC9ZFzBkGhDApUnk1wD2tQkoXEXCCFCZB
 ylvWbRQUoNPDyY9upT7tWOAtdjYXgTA1QAbDXZQ6Gczjgzjf5D+IQyQN
X-Gm-Gg: AZFdTZeZs7RvAt5nwaWSOukc2iVhLiCwAFL5XchYdjombsG4jZ28XKe/YPPGCtZQzas
 81fkW7TDFj3Nw7u3VYgX6ebFxsk4r0FV9D7gaz71RLazT9c+kuDO/yHty7ZxKGMjBxXnDVJ/EYo
 +2JRWyCVT7INjLgCvf81rAoUikb1HlwWQTntHiKVhj6FXHWvREjQcCWwrE4PH2o8TUQGpbjTIsA
 fG35JLK3FeiUHSDIDyLhAwcX5N0J9vOVQ81KaVZ1K4xrBqlPMuFIrmFRi9dbksPHD//r2c2Q8jt
 pwXu3qtBMyWhisSqlkpvovAUHSCwV7sDsN+zD0Uo+W4LplD28to+qUap9lu+qb0yOWrjCitG+xZ
 qPVenHNWBRbmpZZhP7KCN7CfFsqJZpa95T0OiGNG9K4TaHFshOgkkyRaTLnaD55b8lGjpgfmIgc
 IvFM0Ob3QDsceMjtDov2KiLyJzIFlvJIdBI9atT0QH1Pblbp4HWoAGYWQPJo28fefEg6fj1konm
 Se1M3otJEZJeiEExQUABLIgbmjhNw20ZOW/8zxHefLv+D8wL0tGHYf/ALeptbI2XuPoUbrwPGlj
 qErPVrMR4crpnLflt02MW2fNLPmnd1WSRvUIWzJvIl2y
X-Received: by 2002:a05:6000:4510:b0:48b:118e:7454 with SMTP id
 ffacd0b85a97d-4d1ea4b34e5mr4004167f8f.31.1796417050770; 
 Fri, 04 Dec 2026 12:44:10 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 12:44:10 -0800 (PST)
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
Subject: [PATCH net-next v5 2/6] e1000e: disable NAPI when bringing the
 interface down
Date: Fri,  4 Dec 2026 21:43:56 +0100
Message-ID: <20261204204400.87468-3-technoboy85@gmail.com>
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

e1000e_down() only synchronizes with a running NAPI poll, leaving NAPI
enabled, and NAPI is only disabled in e1000e_close().

A page_pool tied to a NAPI instance can only be destroyed when the NAPI
is disabled, as there must be no concurrent users of the pool's direct
recycling cache. This is needed to allocate the Rx buffers from a
page_pool which is created and destroyed when the interface is brought
up and down, e.g. on MTU changes.

Disable NAPI in e1000e_down() and enable it in e1000e_up(), as most
drivers do. e1000e_close() no longer needs to disable it, as when the
device is present it calls e1000e_down(), and when it is not present it
was already brought down when it was detached.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 996bd6f5fa83..4badd502f3ce 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -4257,6 +4257,8 @@ void e1000e_up(struct e1000_adapter *adapter)
 
 	clear_bit(__E1000_DOWN, &adapter->state);
 
+	napi_enable(&adapter->napi);
+
 	if (adapter->msix_entries)
 		e1000_configure_msix(adapter);
 	e1000_irq_enable(adapter);
@@ -4329,7 +4331,7 @@ void e1000e_down(struct e1000_adapter *adapter, bool reset)
 
 	e1000_irq_disable(adapter);
 
-	napi_synchronize(&adapter->napi);
+	napi_disable(&adapter->napi);
 
 	timer_delete_sync(&adapter->watchdog_timer);
 	timer_delete_sync(&adapter->phy_info_timer);
@@ -4774,6 +4776,9 @@ int e1000e_close(struct net_device *netdev)
 
 	pm_runtime_get_sync(&pdev->dev);
 
+	/* A device which is not present was already brought down, and its
+	 * NAPI disabled, when it was detached.
+	 */
 	if (netif_device_present(netdev)) {
 		e1000e_down(adapter, true);
 		e1000_free_irq(adapter);
@@ -4784,7 +4789,6 @@ int e1000e_close(struct net_device *netdev)
 
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
-	napi_disable(&adapter->napi);
 
 	e1000e_free_tx_resources(adapter->tx_ring);
 	e1000e_free_rx_resources(adapter->rx_ring);
-- 
2.56.1

