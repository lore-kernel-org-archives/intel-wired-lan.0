Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0A0606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A1CCUDy9;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=XZrEFWai;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mF8pVPrm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F86B80AC8;
	Sat,  2 Jan 2027 14:12:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0iBO0VcnYTWI; Sat,  2 Jan 2027 14:12:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 09A9780AD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899126;
	b=PzfoL7MKopsHqpO2Z29xMTVFPrdtlNNmYHataBmsh4+YTSt4jMMTLhZ/MhM+YbRxL5Jo
	 FKylllHW9FDYl6kUP5X661eGzKprJp9VPLHntow7yFc5pR5bd4k2r3jALgjoxyA8pfAER
	 gUwsY41FGNxhcVpMYsP99H+LH7QUOKeqnFFX+N88zf4RjCVWZfV94eclWNMfyDT3NE8zR
	 5bP9qp4dvRWSZbvWrxfBeZ1sRs7uaUF/L34XyIHpL6Qfz3RjguwbD9gbjfcWNoF9/1SU8
	 8iRw9zlA66pGOhmOOGDlfigSryM6pdulWSUUY3/nhm8AqvowXEP3aStXtjazYbtNm6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:DKIM-Signature:X-DKIM2-Info:DKIM2-Signature:
	 X-DKIM2-Info:Message-Instance:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=F/7R0zcMYET5z5QQwd0LAu3mOwqnvmA2piQWCE3ldH0=;
	b=OuhyZ3ghIGDeAlhpPp++CVBv+yugvyauhEZEvoQBBwlxPE49vf+2ELjh9Z0JnXp1l+5A
	 l2ydv+zJ0OZGS0KMzQQKRK6wd38MkYR9edbjtzNQNbQ0VSJ/TrNbGh6J4CM2CpvPbZ844
	 +rkGSD6W8GOlSkLglrycszi7q3CQIAQDDrZ76IhhCL4aesl9fcT5u9AoNwQE0WUb4T/c1
	 AA/uCyEriqEV2dfGVeufDokEuFeIA+qsrSBXhImzl7Vxb8CIvXfjznwuH93pfbhuUd+V+
	 VZbx878MxAvqHm/DK8Z3y+xMC01BHie8w1Isx0B3LWTeghA0DpmDmnifxdGHHd2ONKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899126;
	bh=F/7R0zcMYET5z5QQwd0LAu3mOwqnvmA2piQWCE3ldH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A1CCUDy9oBAqqfgnIFRMcZTCGT7+4n5GpgkE+r0MYesZ6JDQf3xCe0NeCiKSHQ3Np
	 jTi8EU11M6cg3qPukHkDORqDCZQs7NBhMY3BZRNvhD7DuZ8Rpaas/RC34fJb38mhAO
	 77vXQKKCGy4aiSgQjyvA02L7Q7olvGDOaDN2seA6/Xx55ffK6VoQU/xEKevuQP1C7l
	 96HWpqfifO6fCkydCK1dos7Bjjx1uxyhAXNceCo75HFn3EXJgl/XMEmT8XCPp3njR5
	 kYfvpUinW/vwxBX3PMuK2Z5FZQzL/SnUlO7Uk5wJcSJfAcZNuPG9GCpgwHmKNQcLJy
	 AXT9Vd0RlO9bQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09A9780AD3;
	Sat,  2 Jan 2027 14:12:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B57912DC
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 00:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A549C400AA
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 00:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hYertsp_He7b for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 00:49:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9758040071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=103.168.172.153
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=103.168.172.153;
 helo=fhigh-a2-smtp.messagingengine.com; envelope-from=ellie@t4t.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net
 header.a=rsa-sha256 header.s=fm3 header.b=XZrEFWai; 
 dkim=pass (2048-bit key,
 unprotected) header.d=messagingengine.com header.i=@messagingengine.com
 header.a=rsa-sha256 header.s=fm1 header.b=mF8pVPrm
Received: from fhigh-a2-smtp.messagingengine.com
 (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9758040071
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 00:49:11 +0000 (UTC)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 8889B140010D
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 19:49:10 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Fri, 01 Jan 2027 19:49:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
 :content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1798850950; x=
 1798937350; bh=F/7R0zcMYET5z5QQwd0LAu3mOwqnvmA2piQWCE3ldH0=; b=X
 ZrEFWairGuhg4NIvOaUPr+seS2lKk689DRt8zK1en7qqQBgVTKP4GUPeEyIaUDCv
 PYloBW5aOfgxrGC9LRcc5vnfc69O5/EPlsktSu8LLyJ6cG96ixMURJkNS5ky8ZAh
 RGSthrSj9k4n07wt8xzIRIrMy6XYjvU//hRuk3HXPpemrYnKfpSQS+Ny4MUdIcw0
 QXJsLmxRejR7UkTBfON9efaJhdi4KyJHENQTwwZzUAN+nw/jSBUiUFqXttkLc13/
 BMeF+CKW0RotV75rN1Xhy/cxI3sKbgPkPgTgyB/NNU36FOMK4N7OqjWEqyTpsK2w
 5XZHgmNOW84VH0c1K6YhA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1798850950; x=1798937350; bh=F
 /7R0zcMYET5z5QQwd0LAu3mOwqnvmA2piQWCE3ldH0=; b=mF8pVPrmjlGEV4KAh
 4W09cwHLQE1mLhdWJrxIVW2QXvv4pDKUixFmMQZrX14XtEvsNZV5svrt9992zkW/
 iZM1N7VCTP0ex+wUEpj5wCtYZeIXX1gcz+MScehFD/uguBYjq2E4nFrcfVMKkl8h
 vw+7k+56NM2zHc59ws6MgyhKrV/nA715lgLILZ4oqjwzLVI3wDN46UNWHGRGNIKv
 iIAqtq/KMsCk2rFAKvl5a3jGFoaGHM9CN1x09nPpGRJcXAC2eXQ6dEPqqExzxHI+
 J8kuTsdT1ShyZrBLWJyOR8/GAfulciPLP51cPZ8sysbO2k56vg64Brp/L7DRV8ah
 RE63Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798850950; d=t4t.net; mf=PGVsbGllQHQ0dC5uZXQ+;
 rt=PGludGVsLXdpcmVkLWxhbkBsaXN0cy5vc3Vvc2wub3JnPg==;
 s=fm3:rsa-sha256:1Yq0HfM7NZvqqcEUzdBLRUNDt2nS/Av4vQx1rHz+dj2YyHt
 Y0LlYfehUlPPvoDWUixKUch3+Hjm7dOp5PFDFezBkETsihAMw9UsWFYRXfL6ngpY
 PQxZou3xbBt7Z5pL4M0m+UgqRxHl383UaE9tBAa+RW5Q6RDf809Ri5f7HeaFdTJH
 UOA9e0qLqhC8HxxthKtcJvMlcEHi03YXdgwqGNoxZ/uTO6Bg7RaMx+gu/2Azv5Vs
 hAppaHI4sZRGDSkuCI+X0dUpEEGbPvm9EYM3jGEwR6eDmLNVKjjudND+D/EE8CSL
 xZgXoqBcgEHUfBrPQeeULT35+4Bih01N/NWbGJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:QL/KTNk8qq+PYZayW/U0x5V0MdczHTwqm41N3We38+Q=:CaUui2rMoLW0lyZ+ru3hNsEFhq70FVg2ahQsGMWJDvE=;
X-ME-Sender: <xms:hkk4a0kQBOYQtiCYaJptRmULxjBZyzWLDOKOYqhTF-5m3bpjsaWu6g>
 <xme:hkk4a6UkFk1B24bbaKDX9c-zEjEGgOyT5xZu8uFehRZQMAQu8TjL2xFD1vZnleJPP
 aRzEw0vcWzMDhypXVPXi1HWNzTW_Z5V_1SJVNYjzjaHRm2vx8eDhNvi>
X-ME-Received: <xmr:hkk4awrjXy433C5NGpu7vJ8AF7TXinC9kPVCHLXbBKIvCXvkjsYNi1HWKbPeCU64XJJPb05mcfSW4xK3ufM6vxaTk8Y_CaQOwi132d43Vr_JDlou0g>
X-ME-Proxy-Cause: dmFkZTGtPFSMmrHQJGu9VFJmuw09/8y/rLsFwr8Nl6pb+V74r35Jd7QmUW/sEwnDZGmUTR
 3kR4/b8Miz7Je0v/IUXnGAT3JWNb4iV0Kb22cPGYM1rPmI/5cREY1vfNha4Nn/CnXNxFxc
 D+GUZyO9nNTMlYwU/TwaNvBcQ0fPZ67iT6B0mw157vFAo7JOmx0KDPB1/BXlQPGBPNDKLM
 XN3z9ZIvA9VdFlMtS/AZSUEiM+ki+x6f9qbcW22ZLh4JaWqRCs14wE+35h/8j0EMnzMQ/i
 l51F0VdArtTXgK1cZWkSaDe3OIGujP65SdI1cSvDg663RQW2z/xJMhZyGr1t0q7LY3ZlP0
 H1V9sg5t3tmmhpQOu0xOUHfgqNe4pvOXrppp3+7qxlrictAud1Ay5a/u4naH4Yv2Rg3T/J
 TfhUzdtT917tATuOuY5kFR1nIAYvUB+UWzIrSyTcjvXsfAmcJZes22WLFxuEAM6sMRp2DD
 HN77ryRycYC/9DAQal88glXd7br2uNeEzusjiVpLhUBK6f5tNSMzJ8btitYASZgIKe/f7l
 aGTHoK8zcseOvOv1ZcY7zLxb9YsdI5PNwSRfHXEyEziOMGQvaGCRMBQyntROS6Kwth0w/v
 3hMTOKYFhT5P2wNv2USkUk0p70EKaD8duqzSKsSIozyiyAEyjXVUQaMdGrNA
X-ME-Proxy: <xmx:hkk4azXzsOu798_PW-Koeolg8IJzHJS0ZrPWEJe9t9Tw9r7EUF1plw>
 <xmx:hkk4a5EOo_nY_jWXqKr5dQLLPMp2PEF6hOVjF_O6x3mNIr9gsbS4qg>
 <xmx:hkk4ayBt9ZKRAMH_cvA0_dzCft7oG5Y9Sn7EbCCIVAT408FlTmmcOA>
 <xmx:hkk4azyEgTNIB0QAwccPLSnovrkcFf-Ol5mGkxGDvINDlTiM4t43uA>
 <xmx:hkk4a1dPKeNc-JnEqgYIijy1OaKFzT6PWMt60x3LmN14Lfj100NoUWih>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 19:49:08 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net v2 1/2] ice: set clear_port_vlan in ops_unsupported
Date: Fri,  1 Jan 2027 16:48:54 -0800
Message-ID: <20270102004855.64672-2-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102004855.64672-1-ellie@t4t.net>
References: <20270102004855.64672-1-ellie@t4t.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:46 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 2946204b3fa8 ("ice: implement bridge port vlan") added
clear_port_vlan to struct ice_vsi_vlan_ops, but omitted it from
ops_unsupported. As documented directly above ops_unsupported, every
entry in struct ice_vsi_vlan_ops must have an unsupported fallback so
callers receive -EOPNOTSUPP instead of dereferencing a NULL pointer.

In switchdev mode, if a VF with an offloaded bridge PVID resets,
ice_vf_vsi_init_vlan_ops() resets the VSI's vlan_ops to ops_unsupported
and calls ice_port_vlan_off(), leaving clear_port_vlan NULL. A
subsequent bridge VLAN removal or port teardown then calls
vlan_ops->clear_port_vlan(port->vsi) in ice_eswitch_br_clear_pvid() and
triggers a kernel NULL pointer dereference (RIP: 0x0).

Initialize ops_unsupported.clear_port_vlan to op_unsupported.

Fixes: 2946204b3fa8 ("ice: implement bridge port vlan")
Signed-off-by: Ellie Ford <ellie@t4t.net>
---
 drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c b/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
index 8c7a9b4..9e8c04a 100644
--- a/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
+++ b/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
@@ -41,6 +41,7 @@ static struct ice_vsi_vlan_ops ops_unsupported = {
 	.ena_tx_filtering = op_unsupported,
 	.dis_tx_filtering = op_unsupported,
 	.set_port_vlan = op_unsupported_vlan_arg,
+	.clear_port_vlan = op_unsupported,
 };
 
 /**
-- 
2.56.1

