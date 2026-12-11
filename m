Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C2A606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 01:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GkjYRLPQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A80D8606F1;
	Fri, 11 Dec 2026 01:08:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iEZlAEds3u7I; Fri, 11 Dec 2026 01:08:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62F2260671
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796951282;
	b=bwv6L3GpqpCE5gTbTskrBSZo3AbIa6P9I8aURQJvmsYU7IglepJkqSmB0QhuvTzZHYsj
	 2xF1AwfuGGKVBcK63hDPWGKIpqI7pZDkhFKfdcLpWEfTRTyugflOkm8De/uumjNqZjuSa
	 P5U3aQiQpnWbrO6lrw+5e1+OguQ9m/swQX/wZzGciYweE01lyclRP2yWVN6l6aT0IcO7U
	 0UNy+8imLUHM60sdpzN5FGeeGaFXX7i3HtzTPVkyj+b6urJ6genk5+IdkiCET+AQpANiZ
	 4N3izrPON1pUlozqz+nTMnxLa93fu3Ne0UJMHqUYTv1ll0VOZQExdwC7mvnUt68+yrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796951282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
	b=bRSHUXRORHicTys/YdDAkKFEoRsEjUKcFZ1PhMSoq33NSwkjIByAY96BgyJNIppgPeRa
	 RXdC18tN4xvp8EaD4qzFLEe4NAWiHtYYLCpYqXUK+Xx1MxKn9CCUk0XoO0eagJxKG+I1N
	 cVwVQ8rdfcqxR0SVjJ8F46dOFZ53cui3nFnbV2SF2JJsEV1jFZkIR9xR0+MSkbURN00P8
	 QtfuCflU9MBcTtCkgfZBt8TLlGKN19Wia6g/u3mq7S9EpQ2IdmWwnCGKZS4HWKE9PgTAS
	 h1TOkVVGRzZyv+buM3jB8XRhsZGK5KjTg+4ZylmWuvs77M2OuV8LnsXAA1els180XDQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796951282;
	bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GkjYRLPQYSRxDJvKbI9GeOQeVsvVT09MuQvnf27q1BPwXGp0bYPB+3IA37qGj0zjU
	 kT2dvpyhZXUq+LSurlLnmdQRNk7mThvzDv3H+gLtNS1x6O9DNi2PL/sLcL5qfphMZG
	 2Nh5otXoVxBgXIp/ajDDS1F7oPAKyqh314GCYABaLIl6I9AZpCYWwK/kF8Lnv7P/2+
	 VcjutagILDyBZo4LOe9gnWcdJYal5YabxiWI2xGLxNP8Qx7Y7QII/rg6NNmThDanAl
	 4SB/mHx9+0cFWZqd/xcs0R+ORQ2oLeLKmFwDaDqhF6xa2eOhiZ+Psr2m/sTyv3+g5h
	 GCwJu/v6G667A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62F2260671;
	Fri, 11 Dec 2026 01:08:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B532426
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:08:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3CE7240AB5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:08:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y6q-IVP45u-T for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 01:07:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 75D4140AA6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.179
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.179;
 helo=mail-yw1-f179.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 75D4140AA6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:07:59 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b4e2ec4b42so2652867b3.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:07:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796951278; x=1797556078;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
 b=Ac5Odak0CPH1JU1tpWZuGCH9pq1Rxce5io7cJoA6ASuaCYfGw3sXPcm5qkrI4atwOA
 Cm+7Rroyj2/sOGJzadmqGzMjhW473pMEcnvdHoBaJOxqiwmj9vTI1LFOonoXRcEwPAow
 tp8lmc3FEerAdRhE8h9RxYPpu4Li88qwwIO+HOc8+/3EXg9itz57vKFZ7tU+82Dr8F3D
 SI3D57bkcTvv8hexYN3UFqT2MlvyBUYYV6fqQlKONftcFz/xkiQqZglGTqiSz8UnOgAE
 qX43Vz1u4hwLRqPgI7EMI+B4HHKgY5I5bU2GGwKsq1FFtFWaEL7ktUo6LCO48n6iqAHV
 FKYA==
X-Gm-Message-State: APuU4Z/ZMCO6gqdSgvVLClJJe6pYZza0AcpSxSf/XD5YGG3BOYujNqgL
 kby6rDWSd6jZm+Xt4VVuH4TD4RkmvRLy+wTMWv09rqdBiiTbxHr9VyhC
X-Gm-Gg: AZFdTZdpWdPiHyAn9I7BWqSSIoTXrtNbLRNGwjs3Vc10RbyDYpPmDAXusFH+VqxN0YZ
 fN06aNkSVCUtXoT7cXI0BbgyZ+WPtSN/c/QW06BG2aXgEDQeqK0EJLClj/aBxT4Jc72RrxaGfV7
 KLKiFcKyW0ML13nuiCTxKAbaFLohdHVXGcSxCtwLc0OvApbXKdjAoRGvW88FxbVxgcQmAajfmBo
 ux4hmSh1fASygqebpYgQS1/3nj1AHyLCgwSJWlwEpahCeqL0EUw5O4Mw/4XsEY53inlo3NllH6x
 zJW/jbk6UqGhEfQf1P6YRRfwzpHxp4OebwxciMm6HswmOOZN7fJCSM5zImi59mdjFbs5+LjmuYq
 28RimULMQdDgNPvkFDjxDAn4ktArXGOx708fjbtymWGI7BCSlhKWwZATrsePG4yNoP5Ho33hW57
 iyka4EUFA+o32BlBAHA3gPSSk9pYXC4O7RyaiiUbmlp+baIkVlHhXWObCDvUwEEgnQNZki8UueF
 5v6czYM26YvWGIbVV4oijMeITRy5vvC+/RO2SgPcQa+ywaO224JLeVw9uAV2oljkr16GA7Sz8Es
 LoYIs+6aij3bZYu4aIQtQQJe776sF4L5TbspxvdYqcKd0f03tLhuNuyb1+McQjnNCi07ZqFKoYg
 MVNvhm9+Wc/KT+I7638IO9EpPrQI2oP5edXDsmGlkj9wBm+tUR2hbIovBJqs602NNXhPeUfenxF
 kmas/kbcOBqTDtbeqtCzHHJ5Io
X-Received: by 2002:a05:690c:f05:b0:8b5:4cff:d81f with SMTP id
 00721157ae682-8b75eadd79dmr6129737b3.42.1796951277924; 
 Thu, 10 Dec 2026 17:07:57 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 17:07:57 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:50 -0500
Subject: [PATCH iwl-next v4 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-e1000-phylink-v4-4-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 3c4f6a097a1a..1efadaa3275c 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

