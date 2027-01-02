Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F35606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SFgWi1hF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeG8hicc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7782580880;
	Sat,  2 Jan 2027 14:24:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wM82F_zwWLSa; Sat,  2 Jan 2027 14:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E722380879
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899840;
	b=TdFrz1PFWZIGR/++lcnNI6Kw0PVFw1c3iyNJOcgxUqIR0EahpQDuXqH4+xH3D2u7d6sP
	 d0Nw01AyQ49c+cqHuuLMrZ1tCDVEuWp73iFNMRdcEmBRLuctO0n9CyZwgCUdbFKGB1S7R
	 m9suO+ltd/b7KeZxzCLM4rqEPkGvOz+rR3WVPuZsdYno7dLdeSsesjKbEd882+0Nl+NZj
	 kFcFpPmoaQqnsYg/OKwmD7dMOVNPieZFPJItaWq9w+wv5gextSnU9IXmTzhuBWWc/wLvz
	 xwXzjcFS08t4CflH+DJ+AjuQPciv+tVTNDgtIC7hsuFoh0jLyPaLNu6SnbcDR2/1swQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899840;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=POp7uw19j3fpOwqFmv5M9Cw3q8pyKkKd+9CIg6yCrWc=;
	b=f0XrmgLdx/CfOTR+1HTRSk1ZoWinbak6BqaUjdRzt6kZyPRjRpYMccmS3iJbEPQFmFp1
	 5ISxk+Dzfv+9gGholGCAFarYB0D7bjyp/rO/on72x+888LHDz0rClxnxyJegs80/bzWoo
	 KnolqylseKJHyIFzjsCgb0Eu7i8UUY771/vZdz6zHx+N7hMyBiw9a1vP3RJ3h1lR0bKIo
	 Fqj1dKr0h+a+ROEKvtjUiL4lQ2N1+Vyzat7/Pnt8F+d4lE66TATt4V5xz6DxS3a0eLdoq
	 GU1sXaHTmjbmr6fa5N6URMlokxJXfEUfR+eRc+0YmhLa+pwplg26G+iOhlQZcN+eb6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899839;
	bh=POp7uw19j3fpOwqFmv5M9Cw3q8pyKkKd+9CIg6yCrWc=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=SFgWi1hF7kp7w7Z63vf2T0T8T5rNuUlUrTF7RA9VV5HbVzl/2fZ8NytjE4sFd5IP2
	 1nDTt94fJN8of/NQIeExQeB01wmdWOvwJSRRFcGsEVshVKRPKTOi9RDgEpYmXcUU/w
	 7opBYH1q50Z4nzYocmbG1lrdqPwnJ2+HvwedgW2kHpSphiwKlfgwO72aGo6gyFCHK6
	 V8bgSDZs0RaE5n1cb+ETagVnvWHYCYsMnIS/MwRasEFpgO2G2QAooJnus3WEDIc35x
	 00irjpQ1OUFocI9a6mRFKpNZMSL7tSH2YhPwsSQY1rnCqhVZLYaTEr9Mrn1fkrVESQ
	 kjmUk3ZxVDsOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E722380879;
	Sat,  2 Jan 2027 14:23:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 894C91A6
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 14:23:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 70197605E7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 14:23:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZZN17I2eayE5 for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 14:23:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 47EDE605E6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FeG8hicc
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 47EDE605E6
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 14:23:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F152541B34;
 Sat,  2 Jan 2027 14:23:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C43821F000D0;
 Sat,  2 Jan 2027 14:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798899835;
 bh=POp7uw19j3fpOwqFmv5M9Cw3q8pyKkKd+9CIg6yCrWc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FeG8hicc2TLagW0jpEeXPfbvX9/PxGiVHa/XIHLmcZ0y1kaZl2zcR2Fz7XP4u1DnN
 HSVpd/7xZ2q+QfYTYQwlbZqGvUKBmmrt2F039S5MPcCW+DzXA/bb+X4o0Y4rW/mQWC
 y//1ibMnyYD3Z7jGn80BzHWdTO9I/jPOLaMch4M3luCLVj0tixidymUq/48tqK4LLX
 7csncl/6lzY5PQM1Rn6SoOjwgDCVQ9+EqyR9pJskQN0BjYXdzkRFT700g+T2OmxoCu
 E5uU27bTU7VjMQwtatkXV+H49jpOqnp3DZIFtkpEp4GehIwGTeQz6d+aWeiGUhLx6B
 /ckS7209JnyiQ==
Message-ID: <sashiko-outbox-295526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2] igb: avoid MAS swap loop with SGMII copper SFPs
To: "Khoa Truong" <foureight84@gmail.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <CACh_WdzYSZGBvQmCVY1z1z5s0NDdCZ+fMSxqspmvVFj3B+=zuA@mail.gmail.com>
References: <CACh_WdzYSZGBvQmCVY1z1z5s0NDdCZ+fMSxqspmvVFj3B+=zuA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:23:55 +0000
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] igb: broken Signed-off-by trailer line in commit message
- [Medium] igb: 2s watchdog pm_schedule_suspend(5s) starves runtime
  suspend
- [Medium] igb: uncancelled suspend timer aborts 8s MAS copper_tries
  failover
- [Medium] igb: E1000_CONNSW_AUTOSENSE_CONF left set when copper_tries
  resets
- [Medium] igb: unmarked reads and RMW race on copper_tries against
  igb_reset()
- [Medium] igb: igb_is_internal_copper() races with
  igb_get_invariants_82575()
- [Low] igb: Fixes trailer wrapped across two lines in commit message
--

commit 59e90e1c1242e8fa46ac8f2d411ab53b8bd739f8
Author: Khoa Truong <foureight84@gmail.com>

> igb: avoid MAS swap loop with SGMII copper SFPs
>
> Hi,
>
> Following up on my earlier report with a v2 patch addressing the
> automated review feedback from sashiko-bot on intel-wired-lan:
>
> Original report:
> https://lore.kernel.org/netdev/CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8j=
GO90ECkpw@mail.gmail.com/T/#u
> Sashiko review:
> https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-20261228/0=
60330.html
>
> On a Cisco ENCS 5400 with an I350 (8086:1522) and Media Auto Sense
> enabled, booting with an SGMII 1000BASE-T copper SFP (FS SFP-GB-GE-T)
> leaves the port stuck resetting in a loop and never linking. The
> driver reports e1000_media_type_copper with sgmii_active set, so
> igb_check_swap_media() mistakes it for the internal copper PHY and
> swaps back to SerDes repeatedly, igb_enable_mas() treats it as
> internal copper when SERDESD is clear, and igb_watchdog_task() forces
> link down while MAS is enabled. (This started on the I350 with
> fb2308ba16bf, which enabled MAS on that part.)
>
> The attached patch adds an igb_is_internal_copper() helper (media_type
> =3D=3D e1000_media_type_copper && !sgmii_active) so SGMII PHYs and copper
> SFPs are treated as the alternate (SerDes-side) media:
> - igb_check_swap_media(): routes !igb_is_internal_copper() through the
> existing SerDes-to-copper wait/swap path (using fallthrough; and
> ~E1000_CTRL_EXT_LINK_MODE_MASK) and resets copper_tries when SERDESD
> is set.
> - igb_enable_mas(): only enables SerDes media detect for internal copper.
> - igb_reset(): clears copper_tries so resets (including igb_down() and
> media_changed resets) don't leave a stale count.
> - igb_watchdog_task(): only forces link down for internal copper,
> clears copper_tries on carrier-up, and guards pm_schedule_suspend()
> with !adapter->copper_tries in both link-down branches.
> - igb_runtime_idle(): skips pm_schedule_suspend() while the port is up
> with MAS enabled on non-internal-copper media and copper_tries is
> non-zero or SERDESD is clear, preventing a 5s runtime suspend before
> the 8s failover completes.
> - Uses READ_ONCE()/WRITE_ONCE() on copper_tries across watchdog/reset
> and runtime_idle.
>
> Changes from v1:
> - Replaced module_plugged with sgmii_active via
> igb_is_internal_copper() in igb_check_swap_media(), igb_enable_mas(),
> igb_watchdog_task(), and igb_runtime_idle().
> - Routed SGMII copper SFPs through the SerDes-to-copper swap path
> instead of the internal-copper-to-SerDes branch, cleared copper_tries
> when SERDESD is set, and used ~E1000_CTRL_EXT_LINK_MODE_MASK.
> - Guarded pm_schedule_suspend() in both igb_watchdog_task() and
> igb_runtime_idle() while waiting on copper_tries / SERDESD.
> - Reset copper_tries in igb_reset() and used READ_ONCE()/WRITE_ONCE().
> - Generated against mainline igb_main.c and added Fixes: and
> Signed-off-by: trailers. (Remove Signed-off-by if you prefer not to
> sign off yet.)

[Severity: High]
Line wrapping puts "Signed-off-by:" at column 0 here, so trailer and DCO
parsers treat it as a malformed Signed-off-by trailer missing a name and
email address.  The email greeting, v1 changelog, testing notes, and draft
note should also move below a "---" separator so they are not recorded in
the commit log.

>
> Fixes: 56cec249167b ("igb: Add new feature Media Auto Sense for 82580
> devices only")

[Severity: Low]
The Fixes trailer is wrapped across two lines.  It needs to be on a single
unwrapped line:

  Fixes: 56cec249167b ("igb: Add new feature Media Auto Sense for 82580 dev=
ices only")

[ ... ]

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 3ebbedbbb2d10..123a4e2e38723 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -2088,6 +2088,12 @@ static void igb_power_down_link(struct igb_adapter=
 *adapter)
>  		igb_shutdown_serdes_link_82575(&adapter->hw);
>  }
> =20
> +static bool igb_is_internal_copper(const struct e1000_hw *hw)
> +{
> +	return hw->phy.media_type =3D=3D e1000_media_type_copper &&
> +	       !hw->dev_spec._82575.sgmii_active;
> +}
> +

[Severity: Medium]
Can igb_is_internal_copper() race with igb_get_invariants_82575() and
misclassify an SGMII or fiber SFP as internal copper?

During a media reset, igb_get_invariants_82575() unconditionally resets
media_type to e1000_media_type_copper and sgmii_active to false before
slow I2C SFP EEPROM reads in igb_set_sfp_media_type_82575() restore the
actual values.  igb_down() does not cancel watchdog_task, and
igb_watchdog_task() does not check __IGB_DOWN or __IGB_RESETTING:

CPU0                              CPU1
igb_reset_task()
  igb_reinit_locked()
    igb_down() -> igb_reset()
      igb_get_invariants_82575()
        media_type =3D copper
        sgmii_active =3D false
        igb_set_sfp_media_type_82575()
          /* I2C / msleep(100) */
                                  igb_watchdog_task()
                                    igb_check_swap_media()
                                      igb_is_internal_copper()  <-- true
                                      wr32(E1000_CTRL_EXT, ...)

This is a data race on media_type and sgmii_active that can clobber
E1000_CTRL_EXT during SFP setup and trigger spurious media resets.
igb_runtime_idle() can hit the same window when igb_watchdog_task() calls
igb_reset() on media_changed without setting __IGB_DOWN, bypassing the
MAS suspend guard.

> @@ -2095,29 +2101,39 @@ static void igb_power_down_link(struct igb_adapte=
r *adapter)
>  static void igb_check_swap_media(struct igb_adapter *adapter)
>  {

[ ... ]

> -	if ((hw->phy.media_type =3D=3D e1000_media_type_copper) &&
> +	if (is_internal_copper &&
>  	    (!(connsw & E1000_CONNSW_AUTOSENSE_EN))) {
>  		swap_now =3D true;
> -	} else if ((hw->phy.media_type !=3D e1000_media_type_copper) &&
> +	} else if (!is_internal_copper &&
>  		   !(connsw & E1000_CONNSW_SERDESD)) {
>  		/* copper signal takes time to appear */
>  		if (adapter->copper_tries < 4) {
> -			adapter->copper_tries++;
> +			WRITE_ONCE(adapter->copper_tries,
> +				   adapter->copper_tries + 1);

[Severity: Medium]
Can this non-atomic read-modify-write on adapter->copper_tries race with
igb_reset() and overwrite the reset count?

igb_down() deletes watchdog_timer but does not call
cancel_work_sync(&adapter->watchdog_task) before calling igb_reset(), so
an already running or queued igb_watchdog_task() can overlap with
igb_reset():

CPU0                              CPU1
igb_check_swap_media()
  read adapter->copper_tries (2)
                                  igb_down() -> igb_reset()
                                    WRITE_ONCE(copper_tries, 0)
  WRITE_ONCE(copper_tries, 3)     <-- clobbers reset with stale count

In addition, the reads of adapter->copper_tries here and in
igb_watchdog_task() are plain loads rather than READ_ONCE(), which is a
KCSAN data race against igb_reset() and contradicts the commit message.

>  			connsw |=3D E1000_CONNSW_AUTOSENSE_CONF;
>  			wr32(E1000_CONNSW, connsw);
>  			return;
>  		} else {
> -			adapter->copper_tries =3D 0;
> +			WRITE_ONCE(adapter->copper_tries, 0);
>  			if ((connsw & E1000_CONNSW_PHYSD) &&
>  			    (!(connsw & E1000_CONNSW_PHY_PDN))) {
>  				swap_now =3D true;
>  				connsw &=3D ~E1000_CONNSW_AUTOSENSE_CONF;
>  				wr32(E1000_CONNSW, connsw);
>  			}
>  		}
> +	} else if (!is_internal_copper) {
> +		WRITE_ONCE(adapter->copper_tries, 0);
>  	}

[Severity: Medium]
Should E1000_CONNSW_AUTOSENSE_CONF also be cleared when copper_tries is
reset here and on carrier-up in igb_watchdog_task()?

Each retry sets E1000_CONNSW_AUTOSENSE_CONF to wake the internal copper
PHY for energy detection, and the swap_now path above is the only place
that clears it.  If SerDes signal or link recovers mid-countdown,
resetting copper_tries to 0 without clearing E1000_CONNSW_AUTOSENSE_CONF
leaves the unused internal copper PHY powered up until a swap or reset.

[ ... ]

> @@ -5838,8 +5864,9 @@ static void igb_watchdog_task(struct work_struct *w=
ork)
>  					return;
>  				}
>  			}
> -			pm_schedule_suspend(netdev->dev.parent,
> -					    MSEC_PER_SEC * 5);
> +			if (!adapter->copper_tries)
> +				pm_schedule_suspend(netdev->dev.parent,
> +						    MSEC_PER_SEC * 5);
> =20
>  		/* also check for alternate media here */
>  		} else if (!netif_carrier_ok(netdev) &&
> @@ -5850,6 +5877,9 @@ static void igb_watchdog_task(struct work_struct *w=
ork)
>  				/* return immediately */
>  				return;
>  			}
> +			if (!adapter->copper_tries)
> +				pm_schedule_suspend(netdev->dev.parent,
> +						    MSEC_PER_SEC * 5);
>  		}
>  	}

[Severity: Medium]
Does calling pm_schedule_suspend() inside the recurring link-down branch
prevent the device from ever runtime-suspending?

igb_watchdog_task() re-arms watchdog_timer every 2 seconds, while
pm_schedule_suspend() cancels any pending suspend timer and pushes
expiration forward to now + 5 seconds.  Whenever link is down with
copper_tries at 0 (for example on internal copper without a fiber signal,
or on SerDes/SGMII with E1000_CONNSW_SERDESD set), every 2-second tick
resets the 5-second timer before it can expire, keeping the PCIe device
out of D3hot indefinitely.

[ ... ]

> @@ -9808,9 +9838,17 @@ static int igb_runtime_idle(struct device *dev)
>  {
>  	struct net_device *netdev =3D dev_get_drvdata(dev);
>  	struct igb_adapter *adapter =3D netdev_priv(netdev);
> +	struct e1000_hw *hw =3D &adapter->hw;
> =20
> -	if (!igb_has_link(adapter))
> +	if (!igb_has_link(adapter)) {
> +		if (!test_bit(__IGB_DOWN, &adapter->state) &&
> +		    (adapter->flags & IGB_FLAG_MAS_ENABLE) &&
> +		    !igb_is_internal_copper(hw) &&
> +		    (READ_ONCE(adapter->copper_tries) ||
> +		     !(rd32(E1000_CONNSW) & E1000_CONNSW_SERDESD)))
> +			return -EBUSY;
>  		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
> +	}
> =20
>  	return -EBUSY;
>  }

[Severity: Medium]
Can an already-armed runtime suspend timer still fire mid-failover and
abort the 8-second copper_tries countdown?

Once pm_schedule_suspend() arms suspend_timer, expiry in
pm_suspend_timer_fn() calls rpm_suspend() directly without re-running
igb_runtime_idle().  If link drops while E1000_CONNSW_SERDESD is still
set (such as unplugging an RJ45 cable from an SGMII copper SFP shortly
before removing the SFP), or when copper_tries wraps back to 0 on the
fifth poll without PHYSD, pm_schedule_suspend() arms the 5-second timer.
Subsequent failover ticks skip pm_schedule_suspend() without cancelling
that timer, so runtime suspend shuts the port down in SerDes/SGMII mode
before failover can complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CACh_WdzYSZGBvQmCVY=
1z1z5s0NDdCZ+fMSxqspmvVFj3B+=3DzuA@mail.gmail.com?part=3D1
