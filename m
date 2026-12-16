Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1D5606A327
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 07:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XBKY5+/3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D04DA60AFB;
	Wed, 16 Dec 2026 07:22:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QDQCgMEJQ0r8; Wed, 16 Dec 2026 07:22:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3010460B10
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797405756;
	b=mNjaAMkWAR0F+GuTLnUdAAZvqxo3v5NFh+I+5CA1AccxuYaqsNy7RqqxcE/sdEl32PXi
	 6v99V7TZsST9243ouOOMjOW4bzs11AXv/Ja/tMT4tTadVKic1ObsZdnqJ+ss0hG4JXfuL
	 +r+4p1Ak0ZvDpMdOOqRRNO6ejSIIQbSkOFIlYQKrj+FFNhuXwMW/aT0Nfujlu+GHqsgE9
	 8BUxPhZALQkbjYu4H9zjinjk68vdxxE150KeuSA66ACQgin0zGrpTocasIs0pSf/e8J0V
	 GhsWxFmDsBRoJvJiyR3oQmjiwR4h7uvypxxD5o6sA3sVl2VP5gQV5t6D9cF4ta6WazA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797405756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
	b=AMjEEb3KIw30sXz9gEMaIeE6GsNUiWl8VqjyUF7DxrlmS4gEehmKGv99k3utS5I8ZwfC
	 cMXaYH4kuMWb5Uh+gIAHEv4OuqgIqivtXkucMZZKEF1p/SVGHcrNlSupYgRp0G+vRL0ED
	 Dbw2nt5Y9DkiKF1wnx+cwuoXcbdyE778I4QZ7YMYuwOkTafRHDM1+KlR3BYicJOdX35Yo
	 B9EjCuzXQwME3Y6owKbAaYFhJMUYhXYOPWKx4ciowuarVPx9MVXQ3WjaNGQ/ZhXU9MzoN
	 5NbHbpA/6kDqK1AakGYF90qfHx03tmLOtrgTp5Yu9hKNK98h115kz7PqyEgqmHY5jJA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797405756;
	bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XBKY5+/3487Rf0J3WHqq5rwCvSv3/1bvkz4GDpJPbplsrsDnJLdE2rCYSXpWB0MAh
	 HwPzdS/VpJFQsh82bxnbKvMUUszJ6EKo/ZfDz1JbwXZhLRgYdZ2dqXVoUqgCG6v8bI
	 ztsdEVmitW/WHnx6GriRWDikaZ3ENXgThyjkb6V0Ik4CrNOMbt42iviyVKK/+/nRX0
	 HjC2+CEphOKIe2ag579I+xJ9SMXhhquytCJh+9Dyg0XFJD2JBKuCZ3bbddmkc0x4vM
	 S88QItwo1Qa0/nl2DSgqElcmkULgESRjzUP+UTB/fAHx2VaU3RwQqF6hzJUcp8Y7df
	 WXEkRaF5Et1sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3010460B10;
	Wed, 16 Dec 2026 07:22:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E44CD7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5400F400C0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9PAc7RsNZyps for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 07:22:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8C7514009B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=209.85.219.53
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.219.53;
 helo=mail-qv1-f53.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com
 [209.85.219.53])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8C7514009B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:32 +0000 (UTC)
Received: by mail-qv1-f53.google.com with SMTP id
 6a1803df08f44-921df7e7f36so19260076d6.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:22:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797405751; x=1798010551;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
 b=sZIz/d9mpr861ek0fOfkLvKhV/0QQVDwwA+EszD7uPzzEmLsAyIckscf4QW3Bvi0CM
 TfZq9BIHy1lzHUuUBxURlOgyMugY3adbqqyqoVQqxA/NNnnlv5ltilUwHtkZjlaUXCKa
 08/4n/FHaJWTMPW3isY1bJ9x0rFdJgGPZqNU9uosdMmgj7uvuWPQowt13xPROVn3sc5+
 PUpjXK46qjLxTpA+PLySRyC58pZ++9NKQ1dHv6sKGnRI3O4hofw+6YEmfibWAcU9SPjD
 pS92kgBJ9EHDvgO+kZg+zvQuOGFGvJlEets7EEYHnPtnPWgiVBphaAS2ztjUoLs4YnjK
 za/w==
X-Gm-Message-State: AB4q+uHo2WubKufC0qt304DhESPdBwL356QS9IScM99I85w0gp6qCcCj
 IK2sDjEmI1bvtCRRtnXyzAhbU17E862KROxxgKHWurbCKWic/8eTxTtp
X-Gm-Gg: AZFdTZcWybtM4UFSoFEKn7JeM+hlEIXB0lwoOdCrt8wIsD91pMcw7+w55c3UYWKCRen
 XSrfmi8QWX+waZTgmJ3GtOecTtWc81Vnkb4DDjM1IFPWpCSyqx7Uwvut6vDZKpTnXtAkorbKaTQ
 bgrADCLTi2KD7P8YRK8AEZvx7WiD+X3rWeAIgz4x6rEllM5g/V4p45c0Nkpbfj5j0OiTIwIMOgJ
 jPq33ZbTmbJB6Vobb+Po4eZA3O7ID/9YEDeg3afbTXpWhp1dTYfxFgpSrqzW52uk8yQluM8zFvO
 rcp/PPHz3bx8and329G86p2X+81FB9+qhM9T1CzFlq2WazDn3308QHDb2FZrP245cV0jKWkqg0r
 4D9rF9p3ST2HPJD0Bbz15pvo+yHJFKUTzQe+UyKg4OLPS0/IFyZXe/+u2VBlIe76ZBuHqylIR20
 +kjcMewIRM6LfofNKMoStK+Cb5+8g3/Ir6s2ZfNtqsqJJgN6El9cHMvSztWqUiNsQrVdtt2qP/O
 4BoQwAIzQQJq6ljLeFgRwzA211fHmY3E5m+d4kFil00bmVyOX+NVrx/g+03xTEiJ/8U1i6oqWrI
 IltS+5xL9v1ItSM2SgiVaE77kzODkVIhWKG6a9QnVWttBuYTNWy8SWx1LpaoqlfvKJrDms3BLdk
 /DCZ9c5e6cwcHEO86Ao4XxnoW/Mjd4bitKK2xL/VFOPkXFeXmbkLo8NVV6w2um5CGraujbDXy2G
 j2t9urBScRFpsShWgIqHpzfcAOwsFa2FLiS0xZPDZHBF2uwQ==
X-Received: by 2002:a05:6214:451c:b0:921:227e:e2d7 with SMTP id
 6a1803df08f44-924358a0480mr29904776d6.43.1797405750822; 
 Tue, 15 Dec 2026 23:22:30 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 23:22:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:24 -0500
Subject: [PATCH iwl-next v5 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-e1000-phylink-v5-4-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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
index e593a3a7ff7f7..bc80a5484ff98 100644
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

