Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14755606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yll3Jzkl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3ZT6zCg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3D3982180;
	Thu, 17 Dec 2026 21:32:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jhQmXGs5arOs; Thu, 17 Dec 2026 21:32:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4E2C28215C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797543168;
	b=jz8fZmOeSnfLJ5YjkeADnOhqyrAzFM4iVYdaW0yJlUq3ue2fokO1T6+EgEnHQiPiDxCQ
	 pozcvfAqAiz8Jr6/yopA9yNmhIHoGoUYAP8DBO7fCjGparXUDrMg2z4w/V+xpeD74aR43
	 zxVpNfe5lZW6D/uI9/clN1yMgLDBa+iQzxfymen0rkMDYiau/wXc19/Uh4yGpnixJ56Lf
	 7d9zmicuVvoGJDTwD2CIx/E3MaRxBkBaWK/KLuF/Q8xCJ/lWfdJ6LolBH4zE2t32UvMA8
	 BdF7wV/8KViEyfsk5r+PcCuat6Icu+YCceG1dsF6hFQ9xJMIcqNHBm0GZZC1HDfqMpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797543168;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=azctjnNIcN99B242fqeeN4oznWEyhlEIHR206FtQsb0=;
	b=Ijx7wb9jOBLlyUnRf+RTkF/HZMSuos7FCZ+MyCKSGX83RUafCdQe2Q3D7nEUSZglJol7
	 s+iJ1RnPyUkW/t4SPHDFmHGSiTmWZvK1GDPI4uvy71mdAdDRyBgEFj/y7bI+LQ3mRkAGS
	 UGkucEACTr5v6L3velYf6N3Ws9fFqRFPAlSnJtmpMbixDv0uw3/L9zhR8LqbTg2wTrFWa
	 qxbjD5Vf0t8ln46vT9Juw32cpA2nycWVIBJisjZcRr+8Vmb83rY5tQgAfIIJ35YYYrFs7
	 SHZSayZA/dMbZ73oEfrzrZNUYOhyc6fk2Lnu0e893rb1MYVnk4kf274sxBjt+dBhPug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797543168;
	bh=azctjnNIcN99B242fqeeN4oznWEyhlEIHR206FtQsb0=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=yll3Jzklm6BOjR3f6/M2m3lFRBZ5Nmr3DUyckdtqysRmSB/WrPLfg1X8aQvXr7gaR
	 mMKweUIRsQGNoj1n2baj/G7hgDlrDLWw2CY+wItmxRM5x1VYa0Q8ty0bqKM+dKAvzV
	 iYeT5yj2LbDB5kR8MKYMjOMbetapqU6d09loHZHe+r/nz1BWsnZKuy6FUG3onidnem
	 agjyklUdUwHRzd2JqItdc9EcWh31mSmoxrgAu0rS15Kq6XFXDVcjfL49bZc9p+SaCo
	 sNRfwxJv4+FE+42VNXeu0JwZLB2KLQ2rOowyaHYZWeKj4kujQQAnw79cVuiSCrxZa8
	 lfKlhWkbceWsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E2C28215C;
	Thu, 17 Dec 2026 21:32:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 51D5A1BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:32:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4436141046
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:32:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3YdsgwCGKM8t for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:32:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D45541014
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=B3ZT6zCg
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4D45541014
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:32:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E9AA40C17;
 Thu, 17 Dec 2026 21:32:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 508A01F000DA;
 Thu, 17 Dec 2026 21:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543165;
 bh=azctjnNIcN99B242fqeeN4oznWEyhlEIHR206FtQsb0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=B3ZT6zCgwrYbdUeo0OU2seAw9Wxh+8etXKvS/TcgGMOIHDrNr2SCinpFQBv3Zj4H8
 N1CMSwu3iA/g2N8Mxabd/nocIdVqGUhyKeT2/wogYJb6PHmh0le5nfAxrqklj1qbn9
 2t5uIZ8H7aPgU5x2cbTSG8L8GzpaS4YlrETm6zmh6bsodhzC0bh58H+837bUz84WHg
 FUCRiXut5x5sSft4dj6ypGjinlEQTwAF6+OkH+EJK4txydgaGBPNPg/g6k/PK5WIro
 4+P9Krfvz6iBZbWd9qWmIEtcEgOUd/8dAam7ynmZhnM99um/zlKJCJA3iIQ6u6GOgR
 5Gs0QgAFShUWg==
Message-ID: <sashiko-outbox-276254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 6/8] ice: E822: move ov_work to
 system_unbound_wq
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261217-jk-e825-e830-timecounter-v7-6-b2071436060a@intel.com>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-6-b2071436060a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:32:44 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: commit message contradicts diff on ov_work workqueue name
--

commit 35743a20cb086d4cd8d96e1085533c84f1a8c055
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: E822: move ov_work to system_unbound_wq

This commit converts the E822 PTP offset validation work item ov_work from a
kthread_delayed_work on the PF kworker thread to a standard delayed_work
queued on system_dfl_wq.

> ice: E822: move ov_work to system_unbound_wq

[ ... ]

> the E822-specific ov_work thread into a standard delayed_work. Queue it on
> the system_dlf_wq, since the task is short and just needs to check and

[Severity: Low]
Both the subject and commit body disagree with the diff on the workqueue
name: the subject names the deprecated system_unbound_wq, and the body
misspells system_dfl_wq as system_dlf_wq.  The code in
ice_ptp_wait_for_offsets() and ice_ptp_port_phy_restart() queues ov_work on
system_dfl_wq, so both should say system_dfl_wq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-jk-e825-e8=
30-timecounter-v7-0-b2071436060a@intel.com?part=3D6
