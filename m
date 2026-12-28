Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACA7606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 17:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=d8tlfEu+;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=QZ+oE7H1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C81D340470;
	Mon, 28 Dec 2026 17:28:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DW6xm-alCyNg; Mon, 28 Dec 2026 17:28:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2362D40506
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798478894;
	b=I2lfXZSjKjwUKsOaD38pjiQ/9bRhZ3O3Quo1TAQ8n6AXG0EizggtPdU1POpAgX+WN/7H
	 n88plokYnxuYagLdbXOVR/hSaWiUhRP6Cz5Hgl00D76cJqEjTkLo4G1xJfnMuC5EGQ/Y9
	 eG3q0UEqosnhr32H/uJEKCx/mikH7vwT1kKUOCPQd8QXHf8GT84rfPDBCkwxVlrzDKPJX
	 YqU7g8r35jgAhnFsQUS09TD/Ks1BixO8EKKMufgDTHPq711NtcwK01Lw2TYoSECsRUS6X
	 GbD/BoZLOLc1J8E8w2QAJCUBRGNXY2btp/qCfPDZMSak4SoB58P4eQGJeCRm+idezlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=w2ggP7BCfAY29QJitd2zqNSTekrmP/e71yQR0pl1UtM=;
	b=U0qn70SxBNagksZIC63eb/20UteDAVot+8L3/4cdbVXCprmL6RzY3q+n5t7+F9PKpVz8
	 zdqw9I7/LMlrNJ1H9UuvXZuJmk/mxVczM/SOjCV/7WpnXJM1dIF8vN6mO6frXtRpD7etM
	 1aAlZQ2HtqaRWw7qqitzFrl8vVsgWwwhVFbzKfxTEX4vWJIZ9r8eumgHluZN963R+4REV
	 D5uDR0n+gRvk/vFlDYSsnPMyU07BAnzSixVAGFZu21WF781PWuhU70J12joeYYXa7HXCh
	 J7dgNt/MEhGYyoeKOJaf8LcSBGe8uSIgUieO/sqqMiPNChCSXLEE5fnIiBaI9AoUXBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798478894;
	bh=w2ggP7BCfAY29QJitd2zqNSTekrmP/e71yQR0pl1UtM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=d8tlfEu+qfv23ywIpVtmTReKQbig0vsobO//NgRv9ZbL+Lk/1pdrKJkwadlfyvsLH
	 sBT37nCATTV/RIB/g65lZW3WsHxEh0VG49UpKlolcGyDnVVS3vAMGilZF1ryKntmEV
	 VZRqXVMBILAITf/mDGqtblVSIwACgMR/7URwYRiKnmrF3Nfjo8AuU/LJgm7jG0B5o4
	 rczq+A/vRaZCSLmTNPaTucG3Lc0T8usRKziZHwNhVeWyY/G50pab9ibjim2BXJWpHm
	 eiQFo+9pIRJ2LYMIIVl/3ybaEKcKD2PQPW/5R6D/KgQxBCdDzYFNQcUe814M1+U2sI
	 C+WZbvabGQXdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2362D40506;
	Mon, 28 Dec 2026 17:28:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F6DA2FE
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 16:14:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2143880A82
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 16:14:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c0XJAOK-u_DW for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 16:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DD7198084D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=m.kowalczyk@ieee.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256
 header.s=google header.b=QZ+oE7H1
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DD7198084D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 16:14:37 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so721449266b.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 08:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ieee.org; s=google; t=1798474476; x=1799079276; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w2ggP7BCfAY29QJitd2zqNSTekrmP/e71yQR0pl1UtM=;
 b=QZ+oE7H1+lo33wOifkpZvE0YdaGleQJMFIumsY54jkXpHmN+/5lWsqZvJOGxyfvIE7
 aPOj+UAQ4T0GKDyt1W58MUn1b2SxgvsCoggBBkyKzBDL4c24R0foKCqzaopT52+hvB+l
 1b/sOyyD3FwHW9GBQPfI98MtIiM6ghDcSOV6w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798474476; x=1799079276;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w2ggP7BCfAY29QJitd2zqNSTekrmP/e71yQR0pl1UtM=;
 b=ftJ8fU8JwP6WNOQoY9NTRa8mqHDKKPmrVjstv9n1/l1XJVtvmiUP/tJgazcQfP/2/k
 1alQ5guayP8a+k/vZTMt8UsJUZKbc04f2fWEvCNJ186yX6hNcXRoCtSArAT4o7E+ffV2
 sj18gS/zYPtsH8h70sW5R1IapvSaC9E4tSkmENe+YeNrHy5DErOTuN2xP+F6WtdMglZz
 chwZvw9DTjWG8/kJDmtkYZH7/ZyAeNJUCPx4hR03QFsfNiBxfKEwpKgzz/8ods1HhW9c
 vTjQQFCHie+wgDbn0HYE5Z9AFsJGskHgZtP5fxcFha4tFBkIHWoWDi558iuI23NxH0V9
 Emsg==
X-Gm-Message-State: AB4q+uFl7CDJKdDxCtprLMossrgpiooOVDfe8g2nv2bKgGw3LMMvIStE
 gjLJgXNo3PuAxmJxiO6GK82111Pve65w7VuJexbByIGyzPqVkl6l5uzFIzakGYqDn7xPumXXQwx
 brty8bBKOA6xViz4gEaTDcD8g+7GUI9BJGOHKO8d2iEzjtn6ttqvneJNs+LS6qcSh43c8s6N1aY
 CNH/8kfG9o9NoZsjDNYRhJ9raPZ7rnnHGT0QT5GzVHpaIzwjQ+WfeEcxAVtQ==
X-Gm-Gg: AZFdTZcbTasp0UGqcviMP9UBMBlZorDNyXa4oGTcDbN5fM3cvhguzzidRnvLDuIa1w6
 0H5X+NLtqz7Fq+KQpK2diHIbae9S9qEUU+Ae4sHg9msYI+QgcNRoKIr2FEr0dKg6ydZ6IEMH+GT
 DripSALn6oM3hpxx3u+Ey3/AKzVKHWHFuUELEc47btnBVh5w60VG5fQ+J7WFtqFHrlmLrt8dgjb
 rKemAlILn75kSZHDa7jkxGfPgyirOve3bTndL/sbJkBrDU6tFTUu0ugx473+P4BkudlBgq+GVmK
 712y+xPys2x70zH6PVcIlgWa7+xy7kQQTontvfB1/ixqeqOmD3/HGY/lHECbDcLfoI5Q3aoS6HP
 EDOllWDsskjeGSmcyTkGrpAlFsWy10U14tVBqH+qeZYxQVXnyErHc07U2iFPqpnjGS2xjPWZjPl
 v9frSHJDRuMM4k+bvCBV+p8NYMkE2ydPNH7GHu/k8WzyhtSDfyajDsa7naxL6r/7zp66dHDau2/
 7zXD0IwI0VgAeMOPjrO21iOFlRRxQQz6E4iENirSzvv9TFWMvX3Ot+DarMnN0IPwkH9A1b47Flx
 X+f3k7db2mdpgY+SEpfwPGAgrEfdawSbOEtHTuyeHH0BHqtDMrlYUDN+qzYLq+F0fjIqhrb0Dj0
 tE0lr8VQMhC4VZrVlCzJyNBoSKG/2C/1zWihzRhbJrTUDk8URY5mkfjHHdBD2teIy79aqwtn6hF
 YqhtG8XjGfTHtMx5PRZHm2X9sxcH0264dEyByDKiEF7mK3Ld0K5XmMTksTdiqdKSucDHsXDAuWg
 yftpmhq+EUKKg==
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c59ea815e86mr1156575566b.26.1798474475942; 
 Mon, 28 Dec 2026 08:14:35 -0800 (PST)
Received: from localhost.localdomain ([89.174.254.11])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a660d0asm780986866b.83.2026.12.28.08.14.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 08:14:35 -0800 (PST)
From: Marcin Kowalczyk <m.kowalczyk@ieee.org>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, dima.ruinskiy@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Subject: [PATCH iwl-net] e1000e: avoid counting linear payload multiple times
 in TSO
Date: Mon, 28 Dec 2026 11:14:13 -0500
Message-ID: <20261228161413.123373-1-m.kowalczyk@ieee.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 17:28:12 +0000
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

e1000_tx_map() adds skb_headlen(skb) for each extra TSO segment.
The linear head can contain payload, even when it initially holds
only headers, since the 82571/2/3 workaround can pull in four bytes.
Counting that payload again inflates the TX byte total used by
e1000_update_itr().

For example, consider four segments with 1440 bytes of payload and
54 bytes of headers each. With 1440 payload bytes in the linear
head, the driver counts 10296 bytes instead of 5976. For a sample
containing just this skb, that can move the TX interrupt moderation
class from low_latency to bulk_latency.

Start with skb->len, which already includes all the payload and one
set of headers. Add skb_tcp_all_headers(skb) for each extra segment.
Read the TCP header before mapping the data for DMA. Keep the full
length for accounting since the u8 length used for TSO setup would
truncate headers longer than 255 bytes.

Tested on an emulated e1000e on the net tree under x86-64 QEMU,
comparing the byte count at TX completion with the sum of the
frame lengths on the virtual link, excluding FCS. The IPv4 case
above went from 10296 to 5976 bytes. A TCPv6 socket sending 4000
bytes in four segments with 254-byte headers went from 5028 to
5016 bytes. With 258-byte headers the count stayed at 5032 bytes.
Compile-tested on x86-64 with W=1 (allyesconfig and allmodconfig).
No physical NIC was tested. Found by comparing the e1000 and e1000e
TX paths. I used test-only kernel hooks to trace TX completion in QEMU.
A custom KUnit test generated the IPv4 skb. The two IPv6 cases
above used TCPv6 sockets. No fault injection was needed.

Codex helped diagnose the counter discrepancy and cross-check the
patch and test harness.

Fixes: bc7f75fa9788 ("[E1000E]: New pci-express e1000 driver (currently for ICH9 devices only)")
Cc: stable@vger.kernel.org
Signed-off-by: Marcin Kowalczyk <m.kowalczyk@ieee.org>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..3615dfa00636 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -5605,6 +5605,12 @@ static int e1000_tx_map(struct e1000_ring *tx_ring, struct sk_buff *skb,
 	unsigned int offset = 0, size, count = 0, i;
 	unsigned int f, bytecount, segs;
 
+	segs = skb_shinfo(skb)->gso_segs ?: 1;
+	bytecount = skb->len;
+	/* The linear head can contain payload. Only the headers repeat. */
+	if (segs > 1 && skb_is_gso(skb))
+		bytecount += (segs - 1) * skb_tcp_all_headers(skb);
+
 	i = tx_ring->next_to_use;
 
 	while (len) {
@@ -5662,10 +5668,6 @@ static int e1000_tx_map(struct e1000_ring *tx_ring, struct sk_buff *skb,
 		}
 	}
 
-	segs = skb_shinfo(skb)->gso_segs ? : 1;
-	/* multiply data chunks by size of headers */
-	bytecount = ((segs - 1) * skb_headlen(skb)) + skb->len;
-
 	tx_ring->buffer_info[i].skb = skb;
 	tx_ring->buffer_info[i].segs = segs;
 	tx_ring->buffer_info[i].bytecount = bytecount;

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
