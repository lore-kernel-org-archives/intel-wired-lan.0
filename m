Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13133606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 04:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=D9J1rgtl;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=dbuT91sr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEF3640C1D;
	Sat, 12 Dec 2026 04:29:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PLXVF-p6ImVx; Sat, 12 Dec 2026 04:29:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D682D40BD6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797049760;
	b=YBk6UTvgCK8QabLUY1oYr8oz7/x8K2BIG9iYEsOXOdjsYELWbzDnCuQfWStki8xlpo0m
	 F8L80XuPyCGQ8zxK8yMsoqAqZxjdisHUZRm4/Oc3wIFME7+u1Xgu3ONIATPgh825lNl/1
	 /aMz56KVgAJLlvrJJbwxyaxFu4ASpgvKEvxTw6Z37sj9hSINjnucPMJ3NOrbVBiWo5OKV
	 rHkSsqF74/0oCS6CtY19ZWV9wFbtOWJWK6Hug7lbmmDFt25jWxAeslqTG+32Yh89ntRzI
	 Dr4nQLNpP7D0Nj70k7UAZwzXWyELlqOtYBa/ep2ur1YIY2dJnX7ruH9mv5o6trLaevQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797049760;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=xv92+WSFWMYk+VZcF6PqEH1VbLNTrOh3zi2xcEjsgY8=;
	b=cs1Dm/ezsq+ZjN/DPNJ0QuyIFbiMwMbBeJvXLKVeT+YM1b/+f+MVnwvs4mKpeGJK1uGG
	 gFyWDUOcw7Hn0MtJ9HESAOkIT+L8CY7xFxjZUsp/fgLQ2M7QlVA7yG/ysQcp9f8zUvDiR
	 s4v0MQLtYJd+hhTBJd5qgMzd3BiuRNtu8TJL/cPG0Hp8QRfipTtWLFaRpEjzNmxIxpwGS
	 Q8e+gZIpectlvr/Rv8sGdg8KhRIN1SEPCwUpURugbmkDp9/Tj19V/xaASqGVwxLpzhVKr
	 WV3HTiEHbY1LsW0DNRLAwUCKBHHpuVg064Ld8dDliqJoNNplEnBmsgzAi3sUw1zLaPw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797049760;
	bh=xv92+WSFWMYk+VZcF6PqEH1VbLNTrOh3zi2xcEjsgY8=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=D9J1rgtluvMfkFz647BNBqn4dofGpo+8AW4ajdNg4as7miWR/ZSa364xiUcf0P/Z4
	 bx+KLeV/A8ejzrfhZJoHA9d2ECpUFjn1S0wkvEp0U7cRbxJjhGjtDLDfuETAEXmS4g
	 HH3BVsbyezSDyg9jfv2nSusvrA3W8q1EmK5t0OcXk/ynt/ISrXslgAjv9O9H/xbNFi
	 JdKtPPJG4aAm1bFWlSGnF5apQZRrFFkDPxmmklHsXGn/mGgYAPWC3kOAurLHoa0fCG
	 7vx0eKsUxoFkyux/9QUTQMPBEhp9ZQH4J8DtWYpc/AURUq5BJGOfDsqDQLwCk9RY6z
	 XFIJaOKlnnfcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D682D40BD6;
	Sat, 12 Dec 2026 04:29:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 17216F3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 04:29:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F1B9560AC9
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 04:29:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id keDcqMEUMjXo for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 04:29:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0122D6067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=180.76.5.236
X-Greylist: delayed 123 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 12 Dec 2026 04:29:07 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=baidu.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256
 header.s=selector1 header.b=dbuT91sr
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=180.76.5.236;
 helo=outbound.baidu.com; envelope-from=prvs=md18008182c6=lirongqing@baidu.com;
 receiver=<UNKNOWN> 
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0122D6067E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 04:29:07 +0000 (UTC)
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Anirudh
 Venkataramanan <anirudh.venkataramanan@intel.com>, Bruce Allan
 <bruce.w.allan@intel.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH net] ice: Reject short IEEE App TLV before the length
 subtraction
Date: Sat, 12 Dec 2026 12:26:40 +0800
Message-ID: <20261212042640.1706-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc2.internal.baidu.com (172.31.3.12) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
 s=selector1; t=1797049618;
 bh=xv92+WSFWMYk+VZcF6PqEH1VbLNTrOh3zi2xcEjsgY8=;
 h=From:To:CC:Subject:Date:Message-ID:Content-Type;
 b=dbuT91srbelxj33gch/PcUbAmD3iKgJ/Bya6B0osoxwOy0l81PP3mS0M4pVr2T553
 ZNxiJLYpZR3qq4cXxvJ9Cgg7/PRXtbInkAMCRvXt7Sxkki2yUIhcdZtdshgcKmxHj8
 zKRLBqjKCqhfASzMlTlgTH3v1qaNO9PqmVmFSoTC/ym3Dlyqz1hQ8wckwxsS2tO7/W
 992u8mlEokxbMoMM9rMyGXaiyiex7dI4a7rdKbrwlyPOPRDaNE11MEPOZz/2EYCEnv
 1jr3efvdLrPegfFuqhZ++wmlDkJehR6hSCgdTPB+5ZXn3HV9e02X8UBgeoj8Tby6B8
 yX4xpIuz5lvkA==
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Li RongQing <lirongqing@baidu.com>

ice_parse_ieee_app_tlv() subtracts the OUI subtype and reserved byte
from the u16 TLV length without checking it first. A malformed APP TLV
shorter than 5 bytes underflows len to almost 65535, and the parse loop
then reads buf[offset + 2] far beyond the LLDP MIB buffer.

Return with no apps parsed when the TLV is too short.  Found by code
inspection and only compile-tested.

Fixes: 0ebd3ff13cca ("ice: Add code for DCB initialization part 2/4")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/net/ethernet/intel/ice/ice_dcb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_dcb.c b/drivers/net/ethernet/intel/ice/ice_dcb.c
index abea84f..e13527b 100644
--- a/drivers/net/ethernet/intel/ice/ice_dcb.c
+++ b/drivers/net/ethernet/intel/ice/ice_dcb.c
@@ -292,6 +292,11 @@ ice_parse_ieee_app_tlv(struct ice_lldp_org_tlv *tlv,
 	/* Removing sizeof(ouisubtype) and reserved byte from len.
 	 * Remaining len div 3 is number of APP TLVs.
 	 */
+	if (len < sizeof(tlv->ouisubtype) + 1) {
+		dcbcfg->numapps = 0;
+		return;
+	}
+
 	len -= (sizeof(tlv->ouisubtype) + 1);
 
 	/* Move offset to App Priority Table */
-- 
2.9.4

