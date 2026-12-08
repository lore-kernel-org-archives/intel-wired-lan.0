Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A545606A330
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AgV0mpC1;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Gns8W8nt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BF87606D9;
	Tue,  8 Dec 2026 15:20:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I6JE4PUtaPef; Tue,  8 Dec 2026 15:20:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34983606C9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796743201;
	b=PRaAAZ201gKNYGGljrxYT1F3X8aqXOdNlyNfeisOs0nmPEj5UC38ofWZAY3m4N7KXjVo
	 f2UzVOeqsytHCDt5KKTgoTcaYWCg2sFksq5xeWR6+LY/ot+ZNrlV6TLHNXgMi78pBqqd3
	 VGPvHZItSUoYo3BYpSy88r+pjtRmYsrrifrTEyFCHkXJ6yjmjpUb/o8SZuXcptWvZwllG
	 /SOZEmJbrP3PZAc4vWcn2wyeL2lIDK0OYXDoYRUSpqXZ6IQhhzikRDewOoe0BB6Qp3Rwo
	 uxL+6XFKTXbtcoRu4xY5Z7Rl9I1U2WRfQCRn/5f5nqZOzjrs4oX17DVWlMDh8TxswAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1AY/EEQEZINsLn4bcmQWID92wRIh4hzyR4PiM2EZcbo=;
	b=Vboxn5wr35EIzzdrPPq62bgQLXAgsmPp6hTiK+krDvcgt3iO4i2ElEdP5zxL0R7wWWaC
	 X4wCqSPJKnUWVKVIFr27wH7hnb0zjtu3Z1vWr5ioF6sEpKMtQdJGencB1fsqObMxuFDg9
	 ck0OOYJ6st5O2RTbrBbzrHwTO9iDkHkiVDzeRyWT9yjN+nY35wPAp7OkIsXHuclKJHSHU
	 mhs9trS7wNRM3cIpz5xSUfk27fdAP3lDiWV+kgFYrLNRbFmS5rI/aSxwk52DYOg5rWveC
	 F+WAbOYaNiC+a3Z3o5vncXAjQSKBU67dd/77GQqGrlPruTDutBLp6fwQ/nk5vpgaGJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796743201;
	bh=1AY/EEQEZINsLn4bcmQWID92wRIh4hzyR4PiM2EZcbo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AgV0mpC1e/OTDya3ex4MirFgpM568/7o3/0DBWx9A3q5HpLLYLJVWFZdXs7a3mXyx
	 7sXlGQqLlagwoyZx5bxvuOs6ZfViC5IWEUniLsior1gfNzKThOsOBmA1ylxI1vLjTI
	 Ubo/KMVxqrSp2xP9XKntCtsF0Hes3QArsjNRJMAfmv4No9VaJt9vZpLUAlfMUYHGPj
	 Q1xm0g6b41TOv5caOVGY6l7kiLoAiTiGiYwSNiPrfCexK7xxhgjStRzd3B1vDsQ0ZZ
	 ur4cugFIzu42pNoZobWU9DBxhA6IeU680Lg1s3aLTDaCYICaa2wtCEtpBE6O3QvXJv
	 nvrzsfbrO/6XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34983606C9;
	Tue,  8 Dec 2026 15:20:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 95FAF1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:19:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 87ADA80E03
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:19:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iAvZkSZgmcr4 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:19:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6EE8380DFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=Gns8W8nt
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6EE8380DFF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:19:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 998EE1A19CE;
 Tue,  8 Dec 2026 15:19:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6711E60259;
 Tue,  8 Dec 2026 15:19:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CBA6111EA0CBE; Tue, 08 Dec 2026 16:19:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796743193; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=1AY/EEQEZINsLn4bcmQWID92wRIh4hzyR4PiM2EZcbo=;
 b=Gns8W8nt8DKgeWSWiNX3u8NaLu+hXJ6/XQG5iFCAOx5aSmKZpvsizc80426p8xTMKVZHno
 MU4ZrlJCTaBcysJXZwyv+3AI10rXQ7/LdNnh2sMt2YLBK5MHYXmL+9jqpaeHFFgoSMnELD
 nas2zzty1niLDdp+LNFZCiKUB9e6QFr3Q7yyNWItqypztefLl1Ad0WyuslTkBJIEmJxLCU
 ffh95cVrZ0Awx9ThQUuKS69yxzRJjE0/8bVM4La5DZvjS2WgPIcrIa0wLFhHnnADxXMuUM
 yEXgK1yvsVKhjT9OtdZvrIMle2MBFDxBKLKqbTI/FUZP5XduogWi1u2ZUL8Elg==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 matttbe@kernel.org, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next 0/2] igb: more Pause support and reporting fixes
Date: Tue,  8 Dec 2026 16:19:42 +0100
Message-ID: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

These 2 patches address some more IGB Pause related issues that were
found while using an i.350-t4 in the NetdevCI (not the DUT, but the peer
used for the stmmac kselftests).

2 more discrepancies were found:
 - IGB doesn't reported Asym Pause as supported, while it does support
   it,
 - IGB reports its pause params incorrectly when pause autoneg is on.

Similar issues were found on ixgbe, a dedicated series will be sent.

None of the patches carry a fixes tag, this is a user-visible change to
a behaviour that's been there from the get go, so we target -next

Thanks,

Maxime

Maxime Chevallier (2):
  igb: report asymmetric pause as supported
  igb: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/igb/igb_ethtool.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

-- 
2.56.1

