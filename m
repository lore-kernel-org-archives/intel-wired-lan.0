Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50DD606A68E
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 14:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=knDEAGt2;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gZakE+r7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE87B80E09;
	Mon, 14 Dec 2026 14:53:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7AECBZ6syTt; Mon, 14 Dec 2026 14:53:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2371F80E20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797260023;
	b=nMEvXazMgl5UJyR5vrK5JlpapjUqkm4+dRXLYVV9x5HFcfi8hw/ALGMk/3pn3A5qbF9g
	 byFd4jk9G2Lw6asKypZ/6INpQfkEmuvt2XuIC5raeoEqu115VHDaznWIz84YDSSb8DEeE
	 JZJKW/pzq+EWW3HkuYH5pDRPc4SNSlZsA8/WsiHWuyT1qP8fuSx/EaMF2ARzYk5bXwpMz
	 skrphPm8R/rabOGmwCVy8PDT/uTzkCxGi8tjzY46uiuQydR7y6tphEFMqKhMAnH8Gpl0x
	 GQGx+gzchu7Jx3ZKtKs7LoRQVWfWekRp8983vF4CLEVlOnuLpI+K+4iPupCOeqkOKbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797260023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Vj7dLcG1A3g1hH7M9qa/3lKpsFsRY66EZxKoL/iURBQ=;
	b=s04fKogKX1VdGHhHofgcU/ZzTQYJwKe2sChNNHwT8oW0XdwaIkC93bZRxoFQMXiNRCS/
	 9+WclKVAdrltqavwAdps4Z6UPGQ4vE7YdWyRAibbQGx2KWY+yo9XaIWW4MVkHUyrA1zep
	 1a4eh7StFdkLZAzYAovJKDMUeyOcFuoDylBfmTW0O8XwDkvbgl6Bmr9nAOTA0OsLB36J9
	 EdfsGrQ2l9MGZGvN1OSySVSmF/jVin+Mkp3VoU9iFDCDfZwp1Au1RjR4jXDJoHm7P+sNP
	 fBXKPfVsTm1lcxunl5R2QCx8zrFp6JVdeSSn7LNiVhGacj3yj9f176ey9W4JZE9TdWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gZakE+r7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797260023;
	bh=Vj7dLcG1A3g1hH7M9qa/3lKpsFsRY66EZxKoL/iURBQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=knDEAGt27+0sJ+MdlZTWqH0UT0aDP41YGzY4ApJtF0E4i/Jof0qsoHKMWEk7W6A0O
	 PcwpZpkr/y/rw6TpOXDhPQzfQCDscJNazslfyIPaWm0n2yZDsQtOzQjlJ/GUUEMvJp
	 8X5RyR4aEQu0HEU2/gTaKttU4/yfSl8YUf+J1aukFadEqncaZomOX+I8NVoE9ZG6Od
	 YrECIS0Z8nEzsP1XPLtDXhDyjx7DX4lg47+ETj7IL811l3pgf8nbuEMpEWKh1gSs3X
	 I3c6QCTIWDlTzcQ5DJMxAuriVd3vz4MmYOOGpN6hyAFcA+LUdOU5QxBJZrz/7qmJQj
	 CYqKwHWosXv1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2371F80E20;
	Mon, 14 Dec 2026 14:53:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2149BD3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:53:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1EBFD80E20
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:53:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kDgdb8qNM_Fd for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 14:53:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A1CE180E09
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=gZakE+r7
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A1CE180E09
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797260018;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Vj7dLcG1A3g1hH7M9qa/3lKpsFsRY66EZxKoL/iURBQ=;
 b=gZakE+r7OBYTYHmAb+pKV71aW6974factI//dkvnfyARo/HWsu20nJzohPViCPv8dr3lCs
 xSvCI9yHKE/7/S+y/aLobM1nBAeNjjgOxWVcsKIynXuPn3qXiI0mpCvVWC1262VWYj/wwi
 P8UXAqPVHjjVpxNUL2rfxNkCdSW9mbU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-_LAF5_wCNF2af-iWMOeyQA-1; Mon,
 14 Dec 2026 14:53:36 +0000
X-MC-Unique: _LAF5_wCNF2af-iWMOeyQA-1
X-Mimecast-MFC-AGG-ID: _LAF5_wCNF2af-iWMOeyQA_1797260013
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B85EB19560B3; Mon, 14 Dec 2026 14:53:32 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EA788180047A; Mon, 14 Dec 2026 14:53:26 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, stable@vger.kernel.org,
 Junfeng Guo <junfeng.guo@intel.com>, Simon Horman <horms@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 Dave Ertman <david.m.ertman@intel.com>,
 Mateusz Palczewski <mateusz.palczewski@intel.com>,
 Leon Romanovsky <leon@kernel.org>,
 Rafal Rogalski <rafalx.rogalski@intel.com>,
 Shiraz Saleem <shiraz.saleem@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 intel-wired-lan@lists.osuosl.org
Subject: [PATCH net] ice: fix HSYMM register out-of-bounds in symmetric RSS XOR
Date: Mon, 14 Dec 2026 15:53:22 +0100
Message-ID: <20261214145324.2823469-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: nmQRHnuhv6gpE5maOr47iS94JvZak3qudiWTvDIB2oU_1797260013
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_rss_config_xor() computes fv_last_word - (src + i) and passes the
result to ice_rss_config_xor_word() as a u8.  When src + i or dst + i
exceeds fv_last_word (23) the subtraction wraps to a large u8.
ice_rss_config_xor_word() derives reg_idx = word / 4 from it, so the
wrapped value sends the HSYMM read-modify-write to a register outside
the profile's six-register block.

ice_rss_cfg_raw_symm() finds a protocol pair at field vector indices
(i, i + len) and checks only that the pair starts inside the parser
profile (i + len < fv_num, fv_num is at most 24), passing the full
protocol field size as len.  A raw RSS pattern from a VF controls
which words of the parsed profile carry the pair, so a guest can
place it right at the end of the vector and drive the wrap.  On E810
with the COMMS DDP package, a pattern that puts the inner IPv4
address pair of an IPIP frame at indices 21 and 23 makes the PF
program SYMM ENA with FV_SYMM_INDX 31, past the 24-word field
vector, into GLQF_HSYMM(prof, 0) and send the mirrored write to
register index 63, an address outside the register block.  The
corrupted configuration is global to the port and survives a PF
reset, only a global reset clears it.

Skip a field pair whose words do not fit the field vector, and bound
the register index in ice_rss_config_xor_word() as defense in depth.

Found by an AI-assisted review of the ice symmetric RSS path, verified on
E810 hardware through the complete VF virtchnl chain.

Fixes: 12ed3e5a03a8 ("ice: add flow parsing for GTP and new protocol field support")
Signed-off-by: Petr Oros <poros@redhat.com>
---
 drivers/net/ethernet/intel/ice/ice_flow.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
index 38ec66f09c35bb..8788cf258f68e5 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -2292,6 +2292,8 @@ ice_rss_config_xor_word(struct ice_hw *hw, u8 prof_id, u8 src, u8 dst)
 	u8 reg_idx;
 
 	reg_idx = src / GLQF_HSYMM_REG_SIZE;
+	if (reg_idx >= GLQF_HSYMM_REG_PER_PROF)
+		return;
 	bits_shift = ((src % GLQF_HSYMM_REG_SIZE) << 3);
 	val = dst | GLQF_HSYMM_ENABLE_BIT;
 
@@ -2315,6 +2317,9 @@ ice_rss_config_xor(struct ice_hw *hw, u8 prof_id, u8 src, u8 dst, u8 len)
 		ICE_FLOW_SW_FIELD_VECTOR_MAX / ICE_FLOW_FV_EXTRACT_SZ - 1;
 	int i;
 
+	if (src + len > fv_last_word + 1 || dst + len > fv_last_word + 1)
+		return;
+
 	for (i = 0; i < len; i++) {
 		ice_rss_config_xor_word(hw, prof_id,
 					/* Yes, field vector in GLQF_HSYMM and
-- 
2.56.1

