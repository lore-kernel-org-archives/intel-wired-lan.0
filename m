Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215AA606A32E
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 15:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Bh668B1C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxlYJgC4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04CC5605DA;
	Sun, 13 Dec 2026 15:18:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DqIwu4owE-Wj; Sun, 13 Dec 2026 15:18:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3A386064B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797175089;
	b=S+FNI4WcK4P6nnhX0CunepiVjiDA/2i2DmJjO3eTAmM/eGR2NX1FSCzyrV2SZliqIhpx
	 2bRNt+s+oTAFOYP5ASC/Czgw9Doo6XK3cRuwlAh7iXuDiBmsPW4cSlndgeenshv6Wx4Yr
	 Z+DHqI+KvaWpzALiDGqM4OOhy0qlcM2MbyliNqKEs7HyrntJuYquYh/iZa94sCgvZ1qAf
	 4H7N/cepLohlJP2LAT9nQUtgbH8SLSka7jjIuvc0cQBa0pCGQ7f48OAF7pStb49KbPmFK
	 daFVqo+BQ1VzcAK4rjBsf4dV+T7rnEzIwObxcS005vqX8HBhoere5thhw0nXWtmf/Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=C/ZzHLKTghBazyiNkHXUcpSKq5xx1OFTk7AnyZcihVw=;
	b=n7ndu9kD7FQmWocVSwKemYIbrycp9mwbe2kZg6gk5i7Phg4MWuk2LyDy69RqMKMJnD2I
	 FlkPq4jWfSxOEqbDFpgzBf0Cs0lctn41Fs6mLuiUb56MQrBb9H0q39J7tnavx8hu4BLic
	 Kq2plVzBDOUr3FXA6Zci7o9FwkXZCVQtA2fuPhVrF8WPgszPP9z8NT8SSrdL8wJyOBTgl
	 baDEt1iCjBexK33Y+9dcz0N4LuaMZsAAsjr3TgLGk1ODRIU2lzKdaN+DCyRU/H+MvfvIv
	 u7xV/NsGizKaYqsfdUx655gJc/XdDszz3ZaMomLMyELSJ147KZ5DM+96amvc4SQTxPw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797175088;
	bh=C/ZzHLKTghBazyiNkHXUcpSKq5xx1OFTk7AnyZcihVw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bh668B1CNE3RWvcFfRAChdzQKUhR1Ne0SE1DRl0pEuurd2yBdrvW0w99NqWgqLRvB
	 2dFZDh0LcaNajt78YwA1cxS47n2z3IJZ87a++3g8yCy4LQE83DsUWZqCB9myazc+ab
	 OYyAYnBrX0eg6wx8I4Z+c8fM4hI9IjBG0QUT0oF+Giv2uWch6Od/Z9I7ICwVCVcNna
	 unrXNnoIVIH6FtqfOwPzw94MDpng5mK0KG6XMIDtqFUmKUS/SAYXUQ0HNyaJNmYG57
	 3H0igFqJSzHM7Ka/DF4yvjfOvvoiXWK8hiWhJ+A1tZPjPov4HKMmzb1WyMR9TpNLf2
	 GeqZnEwIUa1ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3A386064B;
	Sun, 13 Dec 2026 15:18:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5787725E
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49A6E40087
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lrzLiD_SC7tc for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 15:18:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 60B9940070
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CxlYJgC4
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 60B9940070
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 10CD144F5F;
 Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB901F01562;
 Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797175085;
 bh=C/ZzHLKTghBazyiNkHXUcpSKq5xx1OFTk7AnyZcihVw=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=CxlYJgC4B1Q9LV7aLac+yaQPV535WeqM0T0QGR4l3gg9tIukFKyECLBPJ73ZiuPZN
 Ob3aYY/2uqAAasbyoSvRyENWIjReysgc/WbdWPhnCJi/o4cvdvzKV3/0vt8IfU8ZD1
 ge/R/Cyemc5kiXf/0hiQm5WqYnwAGqBxnx3dSiDj+YOpuip2oqPXN5QNJdAh+uVAjI
 i65jSb1+VMEKBIX1qIbTIuqDJgUGX5nPCX+Gh4jPiW2Dx+tAOzrUyjCk1P/WmhdskJ
 QlqETwcZTI2gE/4UXReaQ/ACDScxd6l9dmUgXcFc8AxFLilfb/J9TncoGszi5SeMv2
 fwkmLkzOrMqcQ==
Subject: Re: [PATCH net v3 09/10] ice: program multicast magic wake before
 tearing down the main VSI
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, alexander.nowlin@intel.com, 
 ivecera@redhat.com, aleksandr.loktionov@intel.com
Date: Sun, 13 Dec 2026 15:18:02 +0000
Message-ID: <179717508293.3136.13109358955133917705@kernel.org>
In-Reply-To: <20261209143152.1367868-10-poros@redhat.com>
References: <20261209143152.1367868-10-poros@redhat.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On bonded or teamed ice ports, the WoL setup that this patch
  now programs early in ice_remove() can be overwritten before the PF…

--

ice: program multicast magic wake before tearing down the main VSI

This patch moves the ice_setup_mc_magic_wake() call in ice_remove() so it
runs before the devlink, netdev and VSI teardown. Before the patch it ran
after ice_deinit() had freed pf->vsi, so the Manage MAC Write command was
never sent on shutdown with WoL enabled.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index ea2bac7df4ac7..c698d8bfa79f1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5394,6 +5394,8 @@ static void ice_remove(struct pci_dev *pdev)
>  	if (!ice_is_safe_mode(pf))
>  		ice_remove_arfs(pf);
>  
> +	ice_setup_mc_magic_wake(pf);
> +

[Severity: Medium]

On a bonded or teamed port, can the Manage MAC Write sent here be
overwritten before the PF reset?

At this point the netdev is still registered and ICE_DOWN is still
clear. ICE_DOWN is only set later, in ice_deinit():

ice_deinit() {
	set_bit(ICE_SERVICE_DIS, pf->state);
	set_bit(ICE_DOWN, pf->state);
	...
}

If the ice netdev is a bond slave, the ice_unload() call that follows
leads to a MAC restore:

ice_unload()
  ice_unregister_netdev()
    unregister_netdev()
      NETDEV_UNREGISTER
        bond_slave_netdev_event()
          __bond_release_one(bond_dev, slave_dev, false, true)
            dev_set_mac_address(slave_dev, &ss, NULL)
              ice_set_mac_address()

__bond_release_one() restores the permanent MAC in every case except
active-backup with fail_over_mac=active. netif_set_mac_address() calls
the ndo whenever dev_addr differs from the permanent address. That is
true for every slave except the one whose MAC the bond took, and for all
slaves if the bond MAC was set by hand. The team driver restores the MAC
the same way when a port is removed.

ice_set_mac_address() only refuses the change when ICE_DOWN is set or a
reset is in progress:

	if (test_bit(ICE_DOWN, pf->state) ||
	    ice_is_reset_in_progress(pf->state)) {
		...
		return -EBUSY;
	}

Neither is true here, so it goes on to send a second 0x0108 command. That
command carries the permanent MAC and only UPDATE_LAA_WOL:

	flags = ICE_AQC_MAN_MAC_UPDATE_LAA_WOL;
	err = ice_aq_manage_mac_write(hw, mac, flags, NULL);

This write comes after ice_setup_mc_magic_wake() and before
ice_reset(&pf->hw, ICE_RESET_PFR) in ice_deinit_dev().

The driver code doesn't show whether the firmware clears MC_MAG_EN and
WOL_LAA_PFR_KEEP when a later write leaves them out. Either way, the WoL
LAA ends up set back to the permanent MAC after the setup.

The commit message says:

  "Program it before the netdev and the VSIs are torn down, as it was
  done before that commit, so the current netdev address is used again."

Before 5b246e533d01, ice_remove() set ICE_DOWN before calling
ice_setup_mc_magic_wake() and before unregistering the netdev. The MAC
restore during unregister then failed with -EBUSY and could not overwrite
the setup. This patch moves the call but not the ICE_DOWN ordering, and
ice_main.c is not changed later in the series either.

Should ICE_DOWN, or another flag that ice_set_mac_address() checks, be
set before this call? Another option is to call ice_setup_mc_magic_wake()
after ice_unregister_netdev() but before ice_decfg_netdev() and the VSI
teardown.

>  	devl_lock(priv_to_devlink(pf));
>  	ice_dealloc_all_dynamic_ports(pf);
>  	ice_deinit_devlink(pf);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
