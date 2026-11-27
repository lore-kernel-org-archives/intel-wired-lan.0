Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65257606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ptNFseoe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjATLGBL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4390280E19;
	Mon, 30 Nov 2026 16:22:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tpEo3LJmoMWk; Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 91D7C80E1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055726;
	b=dP+RhbDZf47Vf/HET+AJoLpnLC40Mp8Yfo2NVsnM2O5WJsCFH9B87ufQHGg9+4lFfBZL
	 0CFUvxU1vVLwTT2I024bwNQSYvR03w9pmmtOVkRf7PEAaUCFtpZG9WQ7AydJb0ywq09/u
	 oloXhYq30Xuv6a1oUicalC/4avvGSkzIyAsRMdyVOEMevxTLqnmb9viVUZ1jvPhSprQyY
	 4tChuTU254sFvPkpNhU6qq7KE0uIWPGkoPz8WPgpAWZG3ZWGnZI1iF+8kfmkNN3PCc/94
	 OVyWNZeFKc+H1c6FFX39ca70iAQIsMqlzr11OBu/f32crtLtY6TZQ91wgZxvmf6PjGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055726;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LLbqNYnO454mMUff5E6gIY1DPjJ0b2afsLpoASZgEQk=;
	b=dEDbZEezhxhPlZAgiyTRqXq9gEsfPT9O7lByGbioFsyjFshL2Zm+8Uo4H+XV1x9G0cGA
	 iSOAFJUnJrVTXeg8oXYvgozIrKaJHQFBhOk0fFgbAWyTlKB5NhuW93fO7e7W5g0VV25GF
	 2zMRCg8Z/O5TF9UIS9GI/7kG9WzN6AseTahxssFZaqAiizGHHMN9do8p566ykjWYdvW65
	 URJEMdvvI9JCwMrmLx+vShr+cYpZp8uW8NwejMstHwi6E0d00kLmOKLpYrS+nBhAV8ncC
	 nsHYOUGcke7LJ3wMtY5dMzNJgJyek8KClw4TWcXn9asJ2NxQAeY6mUXL9nnDkGwguFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjATLGBL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055726;
	bh=LLbqNYnO454mMUff5E6gIY1DPjJ0b2afsLpoASZgEQk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ptNFseoeFozICtCYwvPeFr+APcnzLOgJJ7gaAxrtj3WlGuk56nKGF2Y4SbiYFm/xv
	 srVR6Dsh2fWYldCzwD3fxe5XDr8GT0CTy699iIMtNJ5NTTDMubPH3dD/sHp05f4BFv
	 eQgOlj2ChzbGQDiO+C9LlhU6DZut+HafMBMh057VolAsI26H/oSOaTNpstY8NwzNnd
	 +I5h0Omi6u+vyPQxoGAmriX72o+DLm+e60oEtSNncZrZ1kidiwldGYv3ykPWCf6tuj
	 EMFdeyaclX7BssLFPrtzJJ3WeWMs8+Wa6+e4l5kh/NcOnotggEqD5yMQ770Z4Qb95x
	 7Lxni4InHoy5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91D7C80E1A;
	Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4685126D
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 13:28:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 381A980F0E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 13:28:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5YlGM1st5BR2 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 27 Nov 2026 13:28:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4675280C9C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=cyriel.ladriere@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zjATLGBL
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4675280C9C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 13:28:39 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c516a574bffso352199566b.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 05:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795786118; x=1796390918; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LLbqNYnO454mMUff5E6gIY1DPjJ0b2afsLpoASZgEQk=;
 b=zjATLGBLp5yWgu8dQ6PCwu8hRrCuiTh8K//3OAwO7k9OO5wJpUDBMEU8GEH38SBPc3
 NxmpbO44uxgrU8LV+aeGby7xa/t8C1IJHf6cEErxZsd555Vn7CzfLgc3xYx0BSIDoQ2B
 dvIJe5qRisuDxOydCtcocfzFlLvvUn64HlNYpDf4sNIHArZTHFMaGI/lvyicSrGbkFOu
 8/id/ok+kgr+shqBg6EQj1FTjkFj1oipWlId4D5iUJSgC+Ls9kA+PRC7kOPdK44cLdQR
 Si8NCFpHCURsgFVxsr8l97U+EM4momY8SyOmsSLswE4AosiaAtNabs4LV/HAWwqAJ97J
 B5XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795786118; x=1796390918;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LLbqNYnO454mMUff5E6gIY1DPjJ0b2afsLpoASZgEQk=;
 b=elXa54zrfT7D4RM6HpBQOdiout2XTzVB/3SLrXmP2bV4/FFyGHba6EtoVTTMBfQiUf
 1wO1lxBkjGCsNrvD4sKDgs0MBYJJONUpUsP+JpMa+YUce1t7gYfwpyZMdYVT2z3+I/tJ
 ZE56qXVylYvShX52GkdEvWlhgPTqsRU9M/p7XrueAriAGJBmcQL3dIBJ9rWxf2jaAlLw
 e2OTQOo0uBUD3R1eiP3cP+qE6OivC/2SvD8SdN+VnCikJ1n3afQCfyMK09No3l0LIrKu
 3XBawuu9okQ1CkX1HrRZZO64Ispj3Rq0IC6ejgvXUO74X5lY42DkfrhovoP9DYcil0Li
 eAEw==
X-Forwarded-Encrypted: i=1;
 AL+hErEGeDjus+pyNTEdB8oFi4o6FOtyK04Fqh/HMNHPOQH9frFsboGe0s+TV/e/AchhUfuYFkWO0M02xWiFr5ov7Yw=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/TCptJOVTPMoGgdC1N6C5l7bhEI8HdWBxiPH3Xpdd92CxhrA59
 c7tLWt7vrFzsJ1XHTp9Kp5O40dvyHe60voLvn6KlUOIw1AV1MDbXX2CO
X-Gm-Gg: AZFdTZdxIzNxrE8CkbXRBD28xWSI6zCn7+oN7NoW8aWg1exmo77srgvaW1YbXIt8d6U
 uoYcqIvnjVnRSFE3OFweFOcwEPgzObOL+R8dshD/WQ07HEsIsH6N8XkYTfeWTgPBGxPmjoNdArq
 LDwMpeXbW+x5vtTaVofyIRXpzrn8MMMs7/xGne0mzqS+0CuuGavjIB+TstKePZDWJ1gfx1GyvLl
 IEcrcEqlB6B+/3dOAZ+11iVTn39ycdvzRkK42ENxtsI5bxRPIWiBlcZMCBL9LNSmyAspCOgcRhG
 YNhovzmbR5C3FnTQrcuHXnUYWy1lI9ylFlSe0WbXo6JiczjBUf13CZGZh7rFBOMzSpAQ4/LefPA
 q13l5CawMi78DMvHkEgu32phhUv32OkN/xnsMNp6xjc/Wxy0g+ddswxG5YQU0BanNNwHmbVpMoN
 tSYoLFGDFFX5E4coHPSwPpGNUVDkkxMyEIaHiGXoU4k/MqIHwyDzHt2CtsSRR4XLavwjtt12CEG
 +vOKkeCyjjRkcqucas/V26bPscmYI0fX7PaIxF+mzCkU49GwI4rwtqL1t6gzNrio1XXwE417hn8
 QvmRb6Fzi4EdP8Y3u1WN4sOubcDyP7mX8SYolbPIlLcLwA==
X-Received: by 2002:a05:6402:5c9:b0:6b5:7de8:87cd with SMTP id
 4fb4d7f45d1cf-6ba37edda4fmr17675385a12.42.1795786117728; 
 Fri, 27 Nov 2026 05:28:37 -0800 (PST)
Received: from XPS-15.robovision.ai ([78.29.219.39])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370e78a7sm10530361a12.16.2026.11.27.05.28.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 27 Nov 2026 05:28:37 -0800 (PST)
From: Cyriel Ladriere <cyriel.ladriere@gmail.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, kurt@linutronix.de, hawk@kernel.org,
 richardcochran@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Cyriel Ladriere <cyriel.ladriere@gmail.com>
Subject: [PATCH iwl-net] igb: only pull the Rx timestamp header from the first
 buffer of a frame
Date: Fri, 27 Nov 2026 14:28:05 +0100
Message-ID: <20261127132804.975014-2-cyriel.ladriere@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When Rx hardware timestamping is enabled on 82580 and later parts, the
NIC timestamps every received packet in-band: it writes a 16 byte
timestamp header in front of the frame and sets E1000_RXDADV_STAT_TSIP
in the Rx descriptor.

Since commit 5379260852b0 ("igb: Fix XDP with PTP enabled"),
igb_clean_rx_irq() checks TSIP and calls igb_ptp_rx_pktstamp() for every
Rx buffer, including the continuation buffers of a frame that spans
several descriptors (jumbo frames, e.g. MTU 9000 with 3072 byte
buffers). igb_ptp_rx_pktstamp() is meant for the first buffer only; its
only validity check is that the first 8 bytes are zero. When a
continuation buffer happens to start with 8 zero bytes, 16 bytes of
packet data are treated as a timestamp header and removed from the
frame. ip_rcv_core() then drops the packet because skb->len is smaller
than the IP total length (IpExtInTruncatedPkts).

The drop depends on the payload, so retransmissions of the same data are
dropped as well. We hit this with GigE Vision cameras streaming 9000 byte
UDP packets to an I210 with ptp4l running: about one 4K frame in 700 lost
one packet; every original and every resend counted in
IpExtInTruncatedPkts, and a capture on the interface showed those
packets exactly 16 bytes short (8994 instead of 9010 bytes). With Rx
hardware timestamping disabled, or with packets small enough to fit one
Rx buffer, no packet was lost.

Only pull the timestamp header while no skb has been started for the
frame, i.e. from its first buffer, as before the commit above.

Fixes: 5379260852b0 ("igb: Fix XDP with PTP enabled")
Signed-off-by: Cyriel Ladriere <cyriel.ladriere@gmail.com>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..24be1f37cc6a 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -9068,8 +9068,12 @@ static int igb_clean_rx_irq(struct igb_q_vector *q_vector, const int budget)
 		rx_buffer = igb_get_rx_buffer(rx_ring, size, &rx_buf_pgcnt);
 		pktbuf = page_address(rx_buffer->page) + rx_buffer->page_offset;
 
-		/* pull rx packet timestamp if available and valid */
-		if (igb_test_staterr(rx_desc, E1000_RXDADV_STAT_TSIP)) {
+		/* pull rx packet timestamp if available and valid; the
+		 * timestamp header is only present in the first buffer of a
+		 * frame, a continuation buffer (skb already started) holds
+		 * packet data that must not be stripped
+		 */
+		if (!skb && igb_test_staterr(rx_desc, E1000_RXDADV_STAT_TSIP)) {
 			int ts_hdr_len;
 
 			ts_hdr_len = igb_ptp_rx_pktstamp(rx_ring->q_vector,
-- 
2.53.0

