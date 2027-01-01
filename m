Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731C6606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 15:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4n21uvr1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWgFkYV/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4906E80C17;
	Fri,  1 Jan 2027 15:41:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TzIUY00DjAdK; Fri,  1 Jan 2027 15:41:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 90B1280C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798818085;
	b=im7e9U118bZUtbW+rDYJ0vEtXRFSuDJYo/ZpYDaqJhbn6TPUlY9uOx/yBaku/Ef0v3ER
	 FmfJXmqkQP8mr1AHW+fDwmt2sjOc8h7c2K0Bw+THc8sIVJw8vN/RA/RFNDLmynjA6IUgF
	 yZ0IJz+2sanALzW36ArB3amjJp2BVi+3PZx4slqH8IfH08di0p6zVsPNCqahOzAF7djb3
	 rT7SIymxOUUWqx7b4LSeftZmmMflzd/iWlOHQ36x0z8H1nOIoN6XieiIhWoozouvEmjmY
	 P+DTgmLEZUeKjoyQVX4J1SAJeEKoSlo05IMV9i3XtPGdMcIOEtNzjaLhPfJhF99tGNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798818085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5QyOUoSd7YIZu5xx0blqS4Ox0FrI3QGg3RwbNNCsbYU=;
	b=SRcfgeGiyrKi2lRAY11HOBA70fGea3JLM2Nergglq999W73ep4J2HVYfp9tx12S45YwA
	 SDjtlajDwQZlcFAk6qvgUOSE8DehlbOhm+gymaKILG9wwmWsV3a/eZ5H7EVeZ9fBIURlg
	 7NR/FH+gXcqCcgbLtJ9yz5jgOklxjkTBcfWwR6TiovAl9a3XBQHwUAGzU6zFTEg4bmy9o
	 i8Tun/8P0NWqAd5O87iKAcYfurp+UP6/9FDksZ50SCzqdsjpqblIUj5A+wS/DYnhqwDJh
	 Lfz6289ORr1sy13Tv25bCHTrri727Nhhsk3abgPsN8HUZGYxyvPKslQGMkMeDZSnNsA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798818085;
	bh=5QyOUoSd7YIZu5xx0blqS4Ox0FrI3QGg3RwbNNCsbYU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=4n21uvr1n8YLX/+fxCGt+bWsNh7u21HWB2wZgnecQYbxThr9uQtonDRkrof83XA2D
	 6MqurdwPIzForXaj9kWMpWBxIMJKMXx131KyTScP0ElgjbuaP/EAUTiMDYW7F0AWd+
	 9a1/qYxN6B3agqKzSQYcprnWgPqKp0VwRZJSlucgXxyKK8jeTvZ3Dcz5dUCo/PC2qM
	 MjT28QnDW1E6sipZlt8p8Dc6wiV5Sfk01JcUdoQvYGgXV8E+rIE0HtHKus/Umwgd+D
	 FTxH7wVjHBfrrzJuTIRew/2IXlOQR1jzd74P7jotBaPAsTFl67E2ndV2+7TGgU1Otq
	 uIyw/MC5v7s8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90B1280C0B;
	Fri,  1 Jan 2027 15:41:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7664DD7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 67C0E402A9
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N4n5AtHh5rd6 for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 15:41:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 93BFF400C7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DWgFkYV/
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 93BFF400C7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:23 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so51658965e9.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 01 Jan 2027 07:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798818081; x=1799422881; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5QyOUoSd7YIZu5xx0blqS4Ox0FrI3QGg3RwbNNCsbYU=;
 b=DWgFkYV/dsxCiS6pWmGU3Jsm0YVZ1CWAlwLIBoiIpBEUzpx3Cqy9JMSg2ZjFxYHwq/
 Yjrb5gW6VKQWH4EfTTFSjItNxwQBTYuBzRSGA8QHi85HhSFPfY+2z1U9T5XGxBusqHEN
 aG/b5tnOVbjzjhrKXx3OiefVUQkZEzgLo0JE+1XhcThmZWd1FWPr7saUDtqGHvNOAPXz
 MOeWJtrOgVm7jgS/LXS3CraWm9GJETOhvBKjtNP0ceW5bde5JgiPE9UJRnAkll/si2Br
 zndn3goYs7/V0fPrvTrA5KLTyhpfcpZ68FK4xGFjyC6PXC2oxjvx6u2oAOKuWX0rLaah
 hr5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798818081; x=1799422881;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5QyOUoSd7YIZu5xx0blqS4Ox0FrI3QGg3RwbNNCsbYU=;
 b=Ix58ZqTrrcjiBDl+/b2kZr5BEa5ftdFn+fKotjFut8MdqfkXWRCdzvcTxTW8Fornkw
 jySgeeq8RK3wzMPLHTMXNRLqmqjBxRKKVUGsOdvT6Fu0Tc8TASzSKEs6xdREwmKIlJMZ
 ZxbOPs3ePrOcBj0o/lNvlxm4o/i5Tui3nZajGvnfWK3HI1MW63gWWSz3+XnFh8CALMhT
 XtqE1E2P23TaC0T4x1bbx79nkLmXCXbMxG3tnOTeuak0cMeIx0vcHJKNNrZpGcX6qG/R
 RWfaXJ/VNgKEm0s3A3HY+OdvKh0+S93PWvz/xD960o1NTN8JciKBgBUUN7Q1roL167Wo
 pPfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEM5Vl/1Jv6HOvfkr/M864NJuCn/IcAKIkaFEM8qP0wKXUMpFAeTlt9yOoC6uS+Wra3EJZQTiQCqpO/qvvm5DY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEkKiJGnTop6OagNmo9qULJnSyPZREpV+94YYMJc75lGtZBOIzK
 GA4X63HLxTYhuSlPaou0OEM37cTtF2ySEePY86qUc0eODLLDqMvBGR64
X-Gm-Gg: AZFdTZfIT4nvuRjPr9RHDF3TVe+biSSzobiPI5W2nWvrs4WHUoGdtyV8ilO2PGf/9Qo
 2ApZwwo/XVN46pSy5Jf92NAqjJyS7rduHUXpS617KcD18bbbUSBxTPQVdX9iYQhZVcuaGMdELfe
 0pv3IbiImSETzcFdNUbCuu1ndDnu51PSE0fA2j0J4/l6n6nXKWCV8HPNB5BJwN6djMVYC8I+N0E
 i4b/eXV5e/WciWPq5e8qO0mLjKQRzdKf2mqPf567t9CHGNkVbXWdwcXRk554xmgZ8kwygAMTbPG
 7AKQvgk+sraUuhyyMih3OxI2eWn7sb+2be6n8vVY7BS8k9mGbng79yj5dfEFxvn+Pjw90F7hPbg
 CBNoP9c0ZPBT4T0UFjx+V+84CLJWfOi54cvI2pyBYqwnN/GHmaDt6cd02B3ta6+9iNBimQMU14b
 mzwbQ6TJdqjLJN7dLIQtoeJroxCZVUKS//zGrqJnnRiXsvp9Uy8N1DQd7U/oVZTyz062ajyI1Je
 rfzJUplIMLt8AZtUh2eqbIuo+2R7oGnI5G9J4wjlF/Hh2A26sBEhKoBv4cQI51PUdUFVUN3Zbc4
 1hWzNn5MOVG9RRywL45NxGdsXv3zhFx+lSeMc9SMoju5otmr+CGBtrfXU468P73A3W+dbA==
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id
 5b1f17b1804b1-4bdd53ca3b2mr409578695e9.27.1798818081318; 
 Fri, 01 Jan 2027 07:41:21 -0800 (PST)
Received: from metepc ([46.197.184.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm836835535e9.1.2027.01.01.07.41.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:41:21 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Shannon Nelson <sln@onemain.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, Raed Salem <raeds@nvidia.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Leon Romanovsky <leon@kernel.org>
Subject: [PATCH  v2 0/2] ixgbe: fix VF IPsec requests
Date: Fri,  1 Jan 2027 18:28:27 +0300
Message-ID: <20270101154101.574462-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for the IPsec requests that ixgbe VFs send to the PF. Patch 1
fixes a NULL pointer dereference that a trusted VF can trigger. Patch 2
makes adding an SA work again, which always fails since the offload type is
checked.

Do not have the hardware. Both were tested in QEMU by calling the driver
functions on memory instead of registers.

Changes in v2:
- Patch 1: check at the top of the functions
- Patch 2: new, found while looking at the other users of adapter->ipsec

  ixgbe: do not handle VF IPsec requests without IPsec support
  ixgbe: set the offload type of SAs added by a VF

