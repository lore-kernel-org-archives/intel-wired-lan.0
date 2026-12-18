Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82693606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lxfwNab/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpoPc3h+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 63C33822CB;
	Fri, 18 Dec 2026 14:12:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7dT4ElUaiHMg; Fri, 18 Dec 2026 14:12:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A8680822D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603167;
	b=PZ8qwf8LMLTQZ6Q4jttfd6whKkp3iogDYMlIccgvhQgdAR27P2O7fqeerjUJr7LBbW94
	 +M2p5+V7q9iJOjEkY5I1S4mdEvqe+W63YqvtonSvUFR+YCpqzeZOlhP574PVYCmoV2x/Y
	 /c6tqU5Yzy4JzIp+nd7zafj7ZYw/1N9WvrpZOwAhMAGJtB2eN3JY5ildsJHbgxSMQHZZD
	 ViiE4L0mdn8oDc2YStgeTlwmgshwbtmA77Gj3o6eyo+5D7a6pNcVMf9zhlK8eOXzu8bXA
	 QisKhAX2z1VvbNgdGn5GM27PCFFKDj2DtkJib97/gPO0bpe9PaWnQzcOSYEE+1NTIhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603167;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=A2WJqNH4LjuW+9RJe6By09GyUWmL96oE+L9N6IhSdj4=;
	b=arxM3/iLEJOttKK9TOQWPJ3ljKy4V9jQZopaLCWlFypO/xdc2z2pHWcAjSw5JdAkiVe1
	 xcgU0rNP3lWtAn5xx8cMu6avhVJ7ZfCoFwHn4smMc0/Vd5DQ9tdgt0FiOPEEfUZIvS5Jf
	 QdpTLRFKA9qM/ZJ19f2R3NJkFvm/2nktNMeczkS/KxkQbEUbd5024+Fb9kb1/5MWre2tW
	 RQSuoakE9Igu2wL0k7GXMHzsbCvC4wdBjyBnHY11wiCg2xZ+ewRElOsUgQsD4GrhKq61Z
	 mkqBwWQI6OJMamZeK1HrmuJKwAuQHq4LawjKwqDosXh2mcE8PHlq8XvQyVNRacMgD1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpoPc3h+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797603167;
	bh=A2WJqNH4LjuW+9RJe6By09GyUWmL96oE+L9N6IhSdj4=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=lxfwNab/jMTjn8teQlolIEZi3NmY/yq5INYgFguLlVzr8UhlEhkHR67iNlRlqf7vs
	 gCp6t8A11nulFpP2mbEX2jz0JVKDHqRA9KPRKC1w7namI82yAqF/UtbWc44UlKy7Cm
	 20NYcCTII7sXfykIYFOYJ76RcIUk+IPP6ZMWqokEq1oDtf4OFBtQpfBomwIlfW5yUD
	 qqeprLAkhYrIP4FCQoO0+GJ6FtrVvKe7SYDeD2IG63LYC/eT9rZtqolRwwQ9QsOF6Y
	 aUPKCO2p6rbykF3CzihHClGtRqfUkzcJ1OVez957i9nKRxdf3WJaFiKtA4WHl2bLJQ
	 ihJPg0xTbenww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A8680822D2;
	Fri, 18 Dec 2026 14:12:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 030F3475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:12:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 006E3822CD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:12:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GTPZtZofe4le for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:12:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2FBE9822CB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=RpoPc3h+
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2FBE9822CB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:12:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3418C403BB;
 Fri, 18 Dec 2026 14:12:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047611F000DD;
 Fri, 18 Dec 2026 14:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603164;
 bh=A2WJqNH4LjuW+9RJe6By09GyUWmL96oE+L9N6IhSdj4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RpoPc3h+dfeBa8ITNCAkT47lY0ewqHnm930NNjiQTHMk/2N20wQ93GO774sPM2Ggl
 ZKaahyH3GJPEbGw9JXZ/E2TJ3rXLGgY7hkAdzIE/uI9eD08fL+6MjICbJa6HdX/2BI
 jxhd+spcuWTgo+ljEvjGQ5vLEbsS0nsD8t87ssCC8BjPFru+VVbn/cFe5Q6n+ppUHX
 iMSLCYOgRHijsCyaWFKIYfLy6t4wuP9ZUVK9/yBsOhUHr2AXa/37JGICsSRo1GFQuK
 yvoA/clJlTJ+EJtJYP/5WbCu+FEOIu+2+g+6tif/oYgxBVapSkGg6jI9VpSr8S4BaC
 4xv7J3c63rOHQ==
Message-ID: <sashiko-outbox-277875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 01/13] ice: fix aRFS being disabled by a
 rejected ntuple rule
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218140021.20529-2-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-2-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:12:43 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: delayed fdir_perfect_fltr clear widens aRFS race in
  ice_fdir_rem_flow()
--

commit 6060720aafdbaa3cd19f4ffa0fe9a118bab8caf1
Author: Marcin Szycik <marcin.szycik@linux.intel.com>

ice: fix aRFS being disabled by a rejected ntuple rule

This commit moves ice_cfg_fdir_xtrct_seq() in ice_add_ntuple_ethtool()
under fdir_fltr_lock after the location, capacity, and duplicate checks.
It also defers updating hw->fdir_perfect_fltr until after
ice_fdir_set_hw_fltr_rule() succeeds or returns -EEXIST, and clears the
bit in ice_fdir_rem_flow().

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/driver=
s/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index 8805f0efe9773..4ed1889a877d8 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> @@ -400,6 +400,7 @@ ice_fdir_rem_flow(struct ice_hw *hw, enum ice_block b=
lk,
>  		prof->fdir_seg[tun] =3D NULL;
>  	}
>  	prof->cnt =3D 0;
> +	clear_bit(flow, hw->fdir_perfect_fltr);
>  }

[Severity: Medium]
Can clearing hw->fdir_perfect_fltr at the end of ice_fdir_rem_flow()
widen a race with softirq aRFS steering?

Because ice_cfg_fdir_xtrct_seq() now defers assign_bit() until after
ice_fdir_set_hw_fltr_rule(), replacing a default 4-tuple input set with a
non-perfect rule leaves hw->fdir_perfect_fltr set while
ice_fdir_erase_flow_from_hw() sleeps on AdminQ calls:

CPU0 (ethtool -N)               CPU1 (<softirq> / kworker)
ice_cfg_fdir_xtrct_seq()
  ice_fdir_set_hw_fltr_rule()
    ice_fdir_rem_flow()
      ice_fdir_erase_flow_from_hw()
        [sleeps in AdminQ]
                                ice_rx_flow_steer()
                                  ice_arfs_is_perfect_flow_set() =3D=3D true
                                  queue 4-tuple aRFS entry
      clear_bit(flow, ...)
    install non-perfect profile
                                ice_sync_arfs_fltrs()
                                  ice_arfs_add_flow_rules()
                                    ice_fdir_write_fltr() <-- wrong profile

ice_sync_arfs_fltrs() neither holds hw->fdir_fltr_lock nor re-checks
hw->fdir_perfect_fltr, so it programs the queued 4-tuple aRFS rule against
the newly installed non-perfect profile.  Traffic matching the reduced key
is then mis-steered to the aRFS queue and the active aRFS filter count
remains non-zero after hw->fdir_perfect_fltr is cleared.

Moving clear_bit(flow, hw->fdir_perfect_fltr) before
ice_fdir_erase_flow_from_hw() would stop ice_rx_flow_steer() from
observing the flow as perfect during profile teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140021.2052=
9-1-marcin.szycik@linux.intel.com?part=3D1
